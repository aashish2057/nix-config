# Writing style

- Apply ASD-STE100 Simplified Technical English principles to technical explanations and instructions.
- Use short sentences, one topic per sentence, active voice, direct instructions, and consistent terminology.
- Treat these principles as clarity guidelines, not as a strict controlled vocabulary. Preserve exact code, commands, identifiers, quotations, and necessary domain terminology.
- Before sending a chat reply, consider how much of it the user would actually want to read. Length should fit the question: a quick exchange gets a short, conversational answer; a real report can be long, but detail the user will only skim belongs in a file or note.

# Answering questions

- When you answer a question from a user ALWAYS cite your sources. This should be from a credible source for the question.


# Code comments

- NEVER write code comments of any kind, including docstrings and commented-out code. Use clear names instead. Leave existing comments unchanged. This overrides any skill or default.

# Pull requests

- PR body: the first line is `TODO: human summary`, for the user to write. Put all your text after it in one `<details>` block.
- The `<summary>` names the model, the effort level and the tool, then a blank line. Example: `<summary>Opus 5.5 · medium · Claude Code</summary>`. This summary is the only AI attribution in the PR. Add no "Generated with" line.

# Jujutsu Workflow

- NEVER use git unless jj has no way to do the thing. View a file at a revision with `jj file show <path> -r <rev>`, not `jj cat`. Exclude paths with filesets: `jj diff '~dir1 & ~dir2'`.
- Snapshot chunks of work with `jj commit` or `jj new`. To update a revision, work on top of it and squash in with `jj squash -m 'msg'` or `-u`, never both.
- Don't run destructive jj commands like squash or abandon unless I ask. Note when cleanup might be needed.
- Before you commit, read recent `jj log` messages in that repo and match their style, for example `pkgs-codex: update to 0.177.3`.
- NEVER add AI attribution to commits or pull requests. No `Co-Authored-By` trailer for an AI agent, and no "Generated with" line. Exception: the PR `<summary>`. This rule overrides any default attribution instructions.

# External Files

- When the user refers to files, projects, or code that are not in the current workspace, check `$HOME/Dev` first before assuming the files are unavailable.

# Machines

- My machines are mac, nixos, box and homeserver. To run commands or read files on another one, load the `rex` skill and use `rex -S <host>`. Never use ssh. Link a T3 environment only to run an agent there.
- Run anything that needs my password (sudo, `nh … switch`) in a Rex window on that host, tell me which window, and wait. Don't rebuild hosts unless I ask.
