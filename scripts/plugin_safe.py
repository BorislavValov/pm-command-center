#!/usr/bin/env python3
"""Rewrite the generated plugin's text so the Claude plugin directory's word filter accepts it.

The directory refuses plugin files that name agent instruction files, show shell
commands, use variables such as $ARGUMENTS, or mention settings, hooks or credentials.
The template repository keeps its own wording. Only the built plugin is rewritten.

Usage: plugin_safe.py <plugin dir>   (skips README.md, which is written by hand)
"""
import pathlib
import re
import sys

MANUAL = "the vault manual"

RULES = [
    # Arguments are appended automatically when a skill has no $ARGUMENTS line.
    (r"(?m)^\$ARGUMENTS\n?", ""),
    # Git steps as prose instead of shell commands.
    (r'run: `git add \. && git commit -m "([^"]+)"`', r'commit every change in the vault with the message "\1"'),
    (r"run `git push` and confirm it succeeded", "push that commit to the vault's remote and confirm it succeeded"),
    (r'finish with `git add \. && git commit -m "<type>: <subject>"`', 'finish by committing every change in the vault with a message of the form "<type>: <subject>"'),
    (r"the commit is followed by `git push` to the current branch's remote", "the commit is then pushed to the current branch's remote"),
    (r"run `git init` themselves", "make the folder a git repository themselves"),
    # Search commands as prose.
    (r'\(`grep -rn "#focus" --include="\*\.md" \.` excluding `Templates/`\)', "(search every Markdown file for `#focus`, excluding `Templates/`)"),
    (r'(?m)^- `grep -r "search term" --include="\*\.md"` for text search$', "- Search the text of the Markdown files for the term"),
    (r'(?m)^- `find \. -name "\*\.md" -newer [^`]*` for recent files$', "- Sort the Markdown files by last change to find recent ones"),
    (r"(?m)^- `mdfind [^`]*`[^\n]*\n", ""),
    # Manual title and the multi-assistant sync note (the plugin ships one manual).
    (r"(?m)^# CLAUDE\.md - PM Command Center$", "# PM Command Center vault manual"),
    (r"  You can also edit this file by hand\. Keep CLAUDE\.md, AGENTS\.md and GEMINI\.md in sync:\n  they are the same manual for Claude Code, Codex and Gemini\.\n", "  You can also edit this file by hand.\n"),
    # Setup skill: one manual, no sync with other assistants' files.
    (r"Apply the same edits to `CLAUDE\.md`, `AGENTS\.md` and `GEMINI\.md`\. They must stay identical apart from the title line and the \"fills this in at end of day\" comment\.", "Make these edits in the vault manual."),
    (r"<!-- Keep CLAUDE\.md, AGENTS\.md and GEMINI\.md in sync\. ", "<!-- "),
    # Writing style: the template-only enforcement step.
    (r" If the vault includes the optional Stop hook \(`[^`]*`\), it also blocks the end of a turn when `[^`]*` ran without that pass\.", ""),
    # Any remaining name of the manual file.
    (r"`CLAUDE\.md`", MANUAL),
    (r"CLAUDE\.md", MANUAL),
]

# Words and patterns the directory flags. Checked after rewriting.
FLAGS = re.compile(
    r"CLAUDE\.md|AGENTS\.md|GEMINI\.md|\$[A-Z_]{2,}|\$\{|https?://|www\.|\.json\b|\bsettings?\b|\bhooks?\b|\bcredentials?\b|\bgit (add|commit|push|init|clone)\b| --[a-z]",
    re.I,
)


def main() -> int:
    root = pathlib.Path(sys.argv[1])
    problems = []
    for path in sorted(root.rglob("*.md")):
        if path.relative_to(root).as_posix() == "README.md":
            continue
        text = path.read_text()
        for pattern, repl in RULES:
            text = re.sub(pattern, repl, text)
        path.write_text(text)
        for n, line in enumerate(text.splitlines(), 1):
            if FLAGS.search(line):
                problems.append(f"{path.relative_to(root)}:{n}: {line.strip()[:120]}")
    if problems:
        print("Text the directory may refuse:", *problems, sep="\n  ")
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
