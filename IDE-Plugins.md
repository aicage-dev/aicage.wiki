# Use aicage from IDE plugins

An IDE plugin can start `aicage` instead of starting an agent CLI directly. The plugin keeps its IDE interface while
`aicage` runs the agent in its container.

This page uses the JetBrains **CC GUI (Claude or Codex)** plugin as a working example. It supports Claude Code and
Codex. Other IDEs and agents need a suitable plugin plus an equivalent shim script.

## Prerequisites

- Install `aicage` and make sure `aicage claude` or `aicage codex` works from a terminal in the project.
- Complete the normal first-run setup in that terminal.
- IDE plugins cannot display aicage's setup UI, so aicage automatically accepts defaults for their non-TTY launches.
- Configuration per project folder must be done in the terminal.

> **Note:** Automated image pulls and building by aicage are silent and auto-confirmed in such plugins and may cause
> response delays when aicage detects remote updates of images or agent versions.  
> This occurs typically about once a week and the plugin seems to handle it fine.

## Agent shim scripts

Download the shim scripts to a folder of your choice and make them executable.

- Claude Code: [aicage-claude.sh](ide-plugins/jetbrains/cc-ui/aicage-claude.sh)
- Codex: [aicage-codex.sh](ide-plugins/jetbrains/cc-ui/aicage-codex.sh)

To download and setup, run:

```bash
# Define target folder (change to your liking)
export AICAGE_IDE_PLUGINS="$HOME/.aicage/ide-plugins/jetbrains/cc-ui"
# Create target folder
mkdir -p "$AICAGE_IDE_PLUGINS"
# Download script for Claude Code
curl -fsSLo "$AICAGE_IDE_PLUGINS/aicage-claude.sh" \
  https://raw.githubusercontent.com/wiki/aicage/aicage/ide-plugins/jetbrains/cc-ui/aicage-claude.sh
# Download script for Codex
curl -fsSLo "$AICAGE_IDE_PLUGINS/aicage-codex.sh" \
  https://raw.githubusercontent.com/wiki/aicage/aicage/ide-plugins/jetbrains/cc-ui/aicage-codex.sh
# Make scripts executable
chmod +x "$AICAGE_IDE_PLUGINS"/aicage-*.sh
```

<details>

<summary>Alternative: agent shim scripts with debug logging</summary>

### Alternative: agent shim scripts with debug logging

These alternative scripts record the launch command and its arguments, and capture aicage stderr, in a `log` subfolder
next to the script.

- Claude Code: [aicage-claude.debug.sh](ide-plugins/jetbrains/cc-ui/aicage-claude.debug.sh)
- Codex: [aicage-codex.debug.sh](ide-plugins/jetbrains/cc-ui/aicage-codex.debug.sh)

Use them for debugging when you run into issues.

</details>

## JetBrains: CC GUI (Claude or Codex)

<details>

<summary>Codex path overrides in pending PR #1738.</summary>

> **Codex path overrides in pending PR #1738:**  
> The Codex executable-path override is currently in a pending
> [pull request #1738](https://github.com/zhukunpenglinyutong/jetbrains-cc-gui/pull/1738).  
> If the official plugin does not offer that setting yet, download
> [idea-claude-code-gui-0.5.4.zip](https://github.com/aicage-dev/jetbrains-cc-gui/releases/download/v0.5.4-pr01/idea-claude-code-gui-0.5.4.zip)
> from the release [v0.5.4-pr01](https://github.com/aicage-dev/jetbrains-cc-gui/releases/tag/v0.5.4-pr01) in the plugin
> repo fork, then install it using **Settings → Plugins → gear menu → Install Plugin from Disk**.

</details>

Install [CC GUI (Claude or Codex)](https://plugins.jetbrains.com/plugin/29342-cc-gui-claude-or-codex-).

In the CC GUI settings, set the local executable-path override for the agents to the path of the shim scripts:

- Claude CLI Path (override)
- Codex CLI Path (override)

<details>

<summary>Screenshot of CC GUI settings for agent path overrides</summary>

![CC GUI agent path overrides](screenshots/ide-plugins/CC-GUI-agent-cli-path-override.png)

</details>

## Codex sandbox mode

Set CC GUI's **Codex Sandbox Mode** to **danger-full-access**.

<details>

<summary>Screenshot of CC GUI settings for Codex sandbox mode</summary>

![CC GUI Codex Sandbox Mode set to danger-full-access](screenshots/ide-plugins/CC-GUI-codex-sandbox-mode.png)

</details>

This setting controls Codex's sandbox *inside* the aicage container without granting it full access to the host.

<details>

<summary>Alternative: keep Codex's sandbox enabled</summary>

## Alternative: keep Codex's sandbox enabled

This is usually unnecessary when using aicage, but you can keep Codex in `workspace-write` sandboxed mode.
Codex will then use Bubblewrap, which requires extra permissions from the outer Docker container.

Use [aicage-codex.sandbox.sh](ide-plugins/jetbrains/cc-ui/aicage-codex.sandbox.sh) as the Codex path override instead. It adds these
extra arguments to docker-run to make `bubblewrap` work:

```text
--cap-add SYS_ADMIN
--security-opt seccomp=unconfined
--security-opt apparmor=unconfined
```

### Debug shim script for Codex sandbox mode

For debugging use [aicage-codex.debug.sandbox.sh](ide-plugins/jetbrains/cc-ui/aicage-codex.debug.sandbox.sh). It records the launch
command and its arguments, and captures aicage stderr, in a `log` subfolder next to the script.

</details>

## Adapting this for another IDE plugin or agent

The plugin must allow setting a path to the agents executable. Create a shim script per agent that runs
`aicage <agent> "$@"`, make it executable, and select it as the plugin's executable path.

The shims on this page are specific to CC GUI, Claude Code, and Codex. They are examples rather than a
universal IDE plugin integration.
