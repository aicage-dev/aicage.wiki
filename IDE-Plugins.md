# Use aicage in IDEs

Run your coding agent where you work: in your IDE. The IDE keeps its chat and editor integration, while aicage runs
the agent safely in its Docker container.

- [First launch](#first-launch)
- [Agents with ACP](#agents-with-acp)
  - [Codex](#codex)
    - [JetBrains AI Assistant](#jetbrains-ai-assistant)
    - [Visual Studio Code](#visual-studio-code)
- [Agents without ACP](#agents-without-acp)
  - [Claude Code](#claude-code)
    - [JetBrains](#jetbrains)
    - [Visual Studio Code](#visual-studio-code-1)

## First launch

Connect the agent in your IDE using one of the sections below. aicage starts it with the project defaults when no
project configuration exists yet. The first launch may take longer while aicage downloads and prepares the agent
image.

Use the ACP section when your agent supports ACP directly or through a bridge. Otherwise, use its IDE plugin with an
aicage shim.

## Agents with ACP

If your agent has [Agent Client Protocol (ACP)](https://agentclientprotocol.com/) support, use it with an ACP-capable
IDE plugin. Some agents provide ACP directly; others can use a separate ACP bridge project.

For example, OpenCode uses:

```text
aicage opencode acp
```

Use the ACP command documented by your chosen agent.

### Codex

Install the public ACP bridge:

```bash
npm install -g @agentclientprotocol/codex-acp
```

The aicage package includes an ACP shim. Run this to print its full path:

```bash
aicage_root=$(dirname "$(dirname "$(readlink -f "$(command -v aicage)")")")
printf '%s\n' "$aicage_root/config/ide-plugins/aicage-codex-acp.sh"
```

#### JetBrains AI Assistant

In the AI Chat tool window, select **Add Custom Agent** and add this entry, replacing `/full/path/to/` with the
printed directory:

```json
{
  "agent_servers": {
    "aicage-codex": {
      "command": "/full/path/to/aicage-codex-acp.sh"
    }
  }
}
```

The agent then appears in AI Chat. JetBrains' [ACP configuration guide](https://www.jetbrains.com/help/ai-assistant/acp.html)
has the current UI details.

#### Visual Studio Code

Install [ACP Client](https://marketplace.visualstudio.com/items?itemName=formulahendry.acp-client), then add this to
user `settings.json`, replacing `/full/path/to/` with the printed directory:

```json
{
  "acp.agents": {
    "aicage-codex": {
      "command": "/full/path/to/aicage-codex-acp.sh"
    }
  }
}
```

Open the ACP Client panel from the Activity Bar, select `aicage-codex`, and connect.

The official Codex extension is not recommended: it uses `$HOME` as its current working directory by default, which
causes aicage to mount the host home directory.

## Agents without ACP

### Claude Code

Use the agent's IDE plugin and point its executable setting at an aicage shim for your IDE and agent.

#### JetBrains

Install [CC GUI (Claude or Codex)](https://plugins.jetbrains.com/plugin/29342-cc-gui-claude-or-codex-).

##### Bundled shim scripts

The aicage package includes this script. Run this to print its full path:

```bash
aicage_root=$(dirname "$(dirname "$(readlink -f "$(command -v aicage)")")")
printf '%s\n' "$aicage_root/config/ide-plugins/aicage-claude.sh"
```

In the CC GUI settings, set the local executable-path override to the printed path:

- Claude CLI Path (override)

<details>

<summary>Screenshot of CC GUI settings for agent path overrides</summary>

![CC GUI agent path overrides](screenshots/ide-plugins/CC-GUI-agent-cli-path-override.png)

</details>

<details>

<summary>Having trouble starting a shim?</summary>

The debug shims record the launch command and arguments and capture aicage standard error. Use one temporarily while
investigating a setup problem:

- Claude Code: replace `aicage-claude.sh` in the printed path with `aicage-claude.debug.sh`

The logs are in `~/.aicage/logs/ide-plugins/claude/`.

</details>

#### Visual Studio Code

Install [Claude Code](https://marketplace.visualstudio.com/items?itemName=anthropic.claude-code) from the Extensions
view (`Ctrl+Shift+X`).

The aicage package includes a shim. Run this to print its full path:

```bash
aicage_root=$(dirname "$(dirname "$(readlink -f "$(command -v aicage)")")")
printf '%s\n' "$aicage_root/config/ide-plugins/aicage-vscode-claude.sh"
```

Open Settings (`Ctrl+,`) and set:

- Search for `claudeCode.claudeProcessWrapper` and set it to the printed shim path.

Reload the window after changing a path: open the Command Palette (`Ctrl+Shift+P`) and run
**Developer: Reload Window**.

For temporary debugging, replace the final `.sh` in the printed path with `.debug.sh`. The logs are in
`~/.aicage/logs/ide-plugins/claude/`.
