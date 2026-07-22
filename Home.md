# aicage wiki

Run AI coding agents in Docker with a clean separation between your host and the agent runtime.

## Start here

- [How it works](How-It-Works)
- [CLI options](CLI-Options)
- [Docker run pass-through args](Docker-Args)
- [Images and layers](Images)
- [Base image tooling](Base-Image-Tooling)
- [Host networking](Host-Networking)
- [Customization entry point](Customization)
- [Known hiccups](Known-Hiccups)
- [Security and trust](Security-and-Trust)
- [Update behavior](Updates)
- [How to debug](How-To-Debug)

## First-time quick start

- Prerequisites:
  - Docker
  - Python 3.10+ and `pipx`
- Install:

```bash
pipx install aicage
```

- Navigate to your project directory and run:

```bash
cd /path/to/project
aicage <agent>
```

This opens the default Textual configuration UI where you can review and adjust the setup before
starting.

Built-in agent examples:

```bash
aicage agy
aicage claude
aicage codex
aicage copilot
aicage crush
aicage droid
aicage gemini
aicage goose
aicage opencode
aicage qwen
```

`aicage` mounts your project and your agent config into a container that already has a full dev toolchain and the agent.

You can also add your own custom agents. See [Customization](Customization).

If you want the fastest no-menu first run, use:

```bash
aicage --menu none <agent>
```

`--menu none` accepts suggested defaults and skips interactive menus.

## Menu modes

- `aicage <agent>` uses the default Textual configuration UI.
- `aicage --menu simple <agent>` uses the classic line-based prompt menu.
- `aicage --menu none <agent>` skips menus and uses defaults.

Run `aicage <agent>` again whenever you want to review or change the saved config for that agent in
the current project.

Use `--config remove` only when you want to reset the saved config completely.

1. Show project config path and contents:

   ```bash
   aicage --config info
   ```

2. Remove config if needed:

   ```bash
   aicage --config remove
   aicage --config remove <agent>
   ```

## Common scenarios

- Pass arguments to the agent:
  - `aicage <agent> resume <session-id>`
- Share additional host folders:
  - `aicage --share ~/.m2 <agent>`
  - `aicage --share /path/to/data:ro <agent>`
  - Extensions can also define extra shares (host mounts).
- Let the agent use Docker:
  - `aicage --docker <agent>`
- Set environment variables:
  - `aicage -e FOO=bar -- <agent>`
- Use proxies:
  - `aicage` forwards `HTTP_PROXY`, `HTTPS_PROXY`, `ALL_PROXY`, and `NO_PROXY`.
  - See [CLI options](CLI-Options).
- Use host networking or custom networks:
  - See [Host networking](Host-Networking).
- On Windows with a Linux container/WSL workspace:
  - set `git config --global core.autocrlf true` on the Windows host to avoid line-ending diffs.
- Run into first-use setup issues:
  - See [Known hiccups](Known-Hiccups).
- Add custom tools/agents/base images:
  - [Extensions](Customization-Extensions)
  - [Custom agents](Customization-Agents)
  - [Custom base images](Customization-Base-Images)

## Built-in agents

| CLI      | Agent              | Homepage                                                                           |
|----------|--------------------|------------------------------------------------------------------------------------|
| agy      | Antigravity CLI    | [https://antigravity.google/docs/cli-overview](https://antigravity.google/docs/cli-overview) |
| claude   | Claude Code        | [https://claude.com/product/claude-code](https://claude.com/product/claude-code)   |
| codex    | Codex CLI          | [https://developers.openai.com/codex/cli](https://developers.openai.com/codex/cli) |
| copilot  | GitHub Copilot CLI | [https://github.com/features/copilot/cli](https://github.com/features/copilot/cli) |
| crush    | Crush              | [https://github.com/charmbracelet/crush](https://github.com/charmbracelet/crush)   |
| droid    | Factory CLI        | [https://factory.ai/product/cli](https://factory.ai/product/cli)                   |
| gemini   | Gemini CLI         | [https://geminicli.com](https://geminicli.com)                                     |
| goose    | Goose CLI          | [https://goose-docs.ai](https://goose-docs.ai)                                     |
| opencode | OpenCode           | [https://opencode.ai](https://opencode.ai)                                         |
| qwen     | Qwen Code          | [https://qwenlm.github.io/qwen-code-docs](https://qwenlm.github.io/qwen-code-docs) |
