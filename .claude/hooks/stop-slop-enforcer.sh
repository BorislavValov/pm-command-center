#!/bin/bash
# Stop hook: blocks turn-end if /draft-message was invoked in the current turn
# without /stop-slop being run afterwards.
#
# "Current turn" = transcript entries from the most recent real user prompt
# (a user message that isn't just a tool_result wrapper) to the end.
#
# Draft signals (any one, within the current turn):
#   - user message contains <command-name>/draft-message</command-name>
#     (or /pm-command-center:draft-message when installed as the "pm-command-center" plugin)
#   - assistant tool_use: Skill with input.skill == "draft-message" or "pm-command-center:draft-message"
#
# Stop-slop signals (any one, within the current turn):
#   - user message contains <command-name>/stop-slop</command-name>
#   - assistant tool_use: Skill with input.skill == "stop-slop" (or "<plugin>:stop-slop")
#
# Logic: find the latest index of each signal within the current turn.
# If draft index exists and stop-slop index does not come after it, block.
#
# Requires: jq. Without it the hook exits quietly and does nothing.
# The stop-slop skill is a separate install (https://github.com/hardikpandya/stop-slop).
# Without it the hook still blocks once per drafting turn; the block message tells
# the assistant to run the fallback checklist in Writing-Style.md instead. The
# stop_hook_active check below lets the turn end after that single block.

set -e

# Without jq the hook cannot read the transcript, so it steps aside instead of erroring.
if ! command -v jq >/dev/null 2>&1; then
  exit 0
fi

input=$(cat)

# Prevent infinite loops: if we already blocked this turn, let the next stop go.
stop_hook_active=$(jq -r '.stop_hook_active // false' <<< "$input")
if [ "$stop_hook_active" = "true" ]; then
  exit 0
fi

transcript_path=$(jq -r '.transcript_path // empty' <<< "$input")
if [ -z "$transcript_path" ] || [ ! -f "$transcript_path" ]; then
  exit 0
fi

analysis=$(tail -500 "$transcript_path" | jq -s '
  . as $arr |
  ($arr | length) as $n |

  # "Real user" entry: a user message whose content is not solely tool_result items.
  def real_user($i):
    $arr[$i].type == "user" and (
      (($arr[$i].message.content | type) == "string") or
      (($arr[$i].message.content // []) | any(.type != "tool_result"))
    );

  # "Turn boundary" = real user entry not preceded by another user entry.
  def turn_boundary($i):
    real_user($i) and ($i == 0 or $arr[$i - 1].type != "user");

  # Latest turn boundary; fall back to 0 if none found.
  ([range(0; $n) | select(turn_boundary(.))] | last // 0) as $turn_start |

  reduce range($turn_start; $n) as $i (
    {draft: -1, slop: -1, turn_start: $turn_start};
    $arr[$i] as $entry |
    if ($entry.type == "user" and
        ($entry.message.content | type) == "string" and
        ($entry.message.content | test("<command-name>/(pm-command-center:)?draft-message</command-name>"))) then
      .draft = $i
    elif ($entry.type == "user" and
          ($entry.message.content | type) == "string" and
          ($entry.message.content | test("<command-name>/([a-z0-9-]+:)?stop-slop</command-name>"))) then
      .slop = $i
    elif ($entry.type == "assistant") then
      (($entry.message.content // []) | map(select(.type == "tool_use"))) as $tools |
      if ($tools | any(.name == "Skill" and ((.input.skill // "") | . == "draft-message" or . == "pm-command-center:draft-message"))) then
        .draft = $i
      elif ($tools | any(.name == "Skill" and ((.input.skill // "") | . == "stop-slop" or endswith(":stop-slop")))) then
        .slop = $i
      else . end
    else . end
  )
')

draft_idx=$(jq -r '.draft' <<< "$analysis")
slop_idx=$(jq -r '.slop' <<< "$analysis")

# No /draft-message this turn → nothing to enforce.
if [ "$draft_idx" = "-1" ]; then
  exit 0
fi

# /stop-slop happened after /draft-message → allow.
if [ "$slop_idx" -gt "$draft_idx" ]; then
  exit 0
fi

# Block.
jq -nc --arg msg "/draft-message was invoked this turn but the stop-slop Skill was not run afterwards. Run the stop-slop Skill against the drafted message body now before ending the turn. If the stop-slop Skill is not installed, run the fallback checklist at the end of Writing-Style.md instead. Apply the rules to the message content per Writing-Style.md (greetings, closings, lowercase bullets, and channel rules win where they conflict)." \
  '{decision: "block", reason: $msg}'
exit 0
