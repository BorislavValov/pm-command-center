#!/bin/bash
# Regenerates plugins/pm-command-center/ (the Claude Code plugin) from the canonical template files:
#   .claude/commands/*.md      -> plugins/pm-command-center/skills/<name>/SKILL.md
#   scripts/plugin-icon.png    -> plugins/pm-command-center/.claude-plugin/icon.png
#   scripts/plugin-README.md   -> plugins/pm-command-center/README.md
#   LICENSE                    -> plugins/pm-command-center/LICENSE
#   CLAUDE.md, AGENTS.md, GEMINI.md, Dashboard.md, Goals.md, Writing-Style.md,
#   Templates/, numbered folders -> plugins/pm-command-center/vault-scaffold/
#
# The plugin is the directory-safe subset of the template. Left out on purpose:
#   - the Stop hook (.claude/hooks/stop-slop-enforcer.sh): it reads the session transcript,
#     which the Anthropic Software Directory policy is strict about. draft-message still runs
#     the cleanup pass itself; the hook only enforces it. Clone users keep the hook.
#   - triage-email: it drives a third-party webmail site through Claude in Chrome. Clone users keep it.
# Mentions of both are stripped from the scaffold manuals and the setup skill below.
#
# Edit the canonical files, never plugins/pm-command-center/. Run this script, then commit the result.
# Idempotent: running it twice gives identical output. Needs only bash, sed and coreutils.
#
# Usage: scripts/build-plugin.sh

set -euo pipefail

PLUGIN_NAME="pm-command-center"
PLUGIN_VERSION="1.0.1"
PLUGIN_DESCRIPTION="Slash commands for project managers who keep their work in an Obsidian vault: a morning briefing, inbox processing, message drafting in each stakeholder's tone, end of day and weekly summaries."
# Name of the manual inside the scaffold. A CLAUDE.md inside a plugin is not loaded and
# triggers a validate warning, so the scaffold copy is renamed and /pm-command-center:setup renames it back.
SCAFFOLD_CLAUDE="CLAUDE.template.md"

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT="$ROOT/plugins/$PLUGIN_NAME"

cd "$ROOT"

# Command names, derived from the canonical commands.
# Commands kept out of the plugin (see the header).
EXCLUDE=" triage-email "
NAMES=()
for f in .claude/commands/*.md; do
  n="$(basename "$f" .md)"
  case "$EXCLUDE" in *" $n "*) continue ;; esac
  NAMES+=("$n")
done
ALT="$(IFS='|'; echo "${NAMES[*]}")"

rm -rf "$OUT"
mkdir -p "$OUT/.claude-plugin" "$OUT/skills" "$OUT/vault-scaffold"

# --- Manifest -----------------------------------------------------------------
cat > "$OUT/.claude-plugin/plugin.json" <<EOF
{
  "name": "$PLUGIN_NAME",
  "displayName": "PM Command Center",
  "version": "$PLUGIN_VERSION",
  "description": "$PLUGIN_DESCRIPTION",
  "author": { "name": "Borislav Valov" },
  "homepage": "https://github.com/BorislavValov/pm-command-center",
  "repository": "https://github.com/BorislavValov/pm-command-center",
  "supportUrl": "https://github.com/BorislavValov/pm-command-center/issues",
  "privacyPolicyUrl": "https://github.com/BorislavValov/pm-command-center/blob/main/plugins/pm-command-center/README.md#what-this-plugin-runs-reads-and-sends",
  "license": "MIT",
  "keywords": ["project-management", "obsidian", "productivity", "meeting-notes", "task-management"]
}
EOF

# --- README and license (the Claude plugin directory requires both) -----------
cp scripts/plugin-README.md "$OUT/README.md"
cp LICENSE "$OUT/LICENSE"
cp scripts/plugin-icon.png "$OUT/.claude-plugin/icon.png"

# --- Plugin-only edits --------------------------------------------------------
# Drop triage-email mentions from the manuals: the auto-commit list and the Email Triage section.
# Also drop the maintainer note ("Working on the template repository?") and the blank line after it.
strip_manual() {
  sed -e 's#`/triage-email`, ##' | awk '
    /^> \*\*Working on the template repository\?\*\*/ { gap=1; next }
    gap && /^$/ { gap=0; next }
    { gap=0 }
    /^## Email Triage/ { skip=1; next }
    skip && /^## / { skip=0 }
    !skip { print }
  '
}
# Drop the email question and the MAIL_URL step from the setup interview, and the
# clone-only "Tidy a cloned vault" phase (the scaffold has no repo files to tidy).
strip_setup() {
  sed -e 's#the two quoted notes at the top ("Not set up yet?" and "Working on the template repository?")#the quoted "Not set up yet?" note at the top#' | awk '
    /^### Phase 5: Tidy a cloned vault/ { tidy=1; next }
    tidy && /^### Phase 6: Wrap up/ { tidy=0; print "### Phase 5: Wrap up"; next }
    tidy { next }
    /^5\. \*\*Email triage\*\*/ { skip=1; next }
    skip && /^6\. \*\*Version control\*\*/ { skip=0; sub(/^6\./, "5.") }
    skip { next }
    /\{\{MAIL_URL\}\}/ { next }
    { print }
  '
}

# --- Skills -------------------------------------------------------------------
# Rewrite /command to /pm-command-center:command. A reference counts when the slash follows
# start of line, space, backtick, quote or an opening bracket, and the name is not
# followed by a path or word character, so paths like .claude/commands/setup.md
# and URLs are left alone. Two passes handle references separated by one character.
prefix_refs() {
  local re="(^|[ \`\"(])/($ALT)([^A-Za-z0-9_/.-]|\\.[^A-Za-z0-9]|\\.\$|\$)"
  sed -E "s#$re#\\1/$PLUGIN_NAME:\\2\\3#g" | sed -E "s#$re#\\1/$PLUGIN_NAME:\\2\\3#g"
}

# Plugin-only first phase for the setup skill.
setup_preamble() {
  cat <<EOF
## Phase 0: Install the vault structure (plugin only)

This skill ships inside a plugin, so the project you are in may not be a PM Command Center vault yet. Check first, then continue with Phase 1.

1. The vault counts as present when \`CLAUDE.md\` and the folders \`00-Inbox\` to \`06-Weekly\` and \`Templates\` all exist in the current project directory. If they do, skip to Phase 1.
2. Otherwise tell the user what you are about to copy and into which directory, then copy everything from \`\${CLAUDE_PLUGIN_ROOT}/vault-scaffold/\` into the current project directory, preserving the folder structure (include hidden files such as \`.gitkeep\`).
3. Drop the \`.template\` part of three names as you copy them: \`$SCAFFOLD_CLAUDE\` becomes \`CLAUDE.md\`, \`AGENTS.template.md\` becomes \`AGENTS.md\` and \`GEMINI.template.md\` becomes \`GEMINI.md\`. The plugin directory does not accept assistant instruction files under their real names.
4. Never overwrite an existing file silently. For each file that already exists, ask the user whether to keep theirs, replace it, or skip it, and keep theirs by default. Existing folders are merged, not replaced.
5. Say what you copied and what you skipped, then continue with Phase 1.

Note for the rest of this skill: the commands are installed as a plugin, so they are invoked as \`/$PLUGIN_NAME:<name>\` (for example \`/$PLUGIN_NAME:today\`). The \`.claude/commands/\` folder from the clonable template does not exist here, and nothing needs to be added to \`.claude/settings.json\`. The plugin registers no hooks.

EOF
}

for name in "${NAMES[@]}"; do
  src=".claude/commands/$name.md"
  dir="$OUT/skills/$name"
  mkdir -p "$dir"
  desc="$(head -n 1 "$src" | sed -e 's/\\/\\\\/g' -e 's/"/\\"/g')"
  {
    echo "---"
    echo "name: $name"
    echo "description: \"$desc\""
    echo "disable-model-invocation: true"
    echo "---"
    echo
    echo "<!-- Generated from .claude/commands/$name.md by scripts/build-plugin.sh. Edit that file, not this one. -->"
    echo
    if [ "$name" = "setup" ]; then
      # Keep the first line (summary) and the intro paragraph, then insert Phase 0
      # right before "## Instructions".
      PRE="$(setup_preamble)" awk '
        /^## Instructions/ && !done { print ENVIRON["PRE"]; print ""; done=1 }
        { print }
      ' "$src" | strip_setup | prefix_refs
    else
      prefix_refs < "$src"
    fi
  } > "$dir/SKILL.md"
done

# --- Vault scaffold -----------------------------------------------------------
SC="$OUT/vault-scaffold"
strip_manual < CLAUDE.md > "$SC/$SCAFFOLD_CLAUDE"
for f in AGENTS GEMINI; do
  strip_manual < "$f.md" > "$SC/$f.template.md"
done
for f in Dashboard.md Goals.md Writing-Style.md; do
  cp "$f" "$SC/$f"
done
cp -R Templates "$SC/Templates"
for d in 00-Inbox 01-Daily 02-Projects 03-People 04-Meetings 05-Comms 06-Weekly; do
  mkdir -p "$SC/$d"
  : > "$SC/$d/.gitkeep"
done
# Drop OS cruft if any slipped in.
find "$OUT" -name .DS_Store -delete

echo "Built $OUT (version $PLUGIN_VERSION, ${#NAMES[@]} skills)"
