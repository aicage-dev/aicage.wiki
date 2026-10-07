# aicage wiki

Run AI coding agents in Docker with a clean separation between your host and the agent runtime.

## Quick start

Install:

```bash
pipx install aicage
```

### Choose your agent

Built-in agent examples:

```bash
aicage amp
aicage auggie
aicage claude
aicage codex
aicage copilot
aicage droid
aicage gemini
aicage goose
aicage kimi
aicage kiro-cli
aicage opencode
aicage qwen
aicage vibe
```

You can also add your own custom agents. See [Customization](Customization).

### Use aicage in your IDE

Use aicage from your IDE when your agent and IDE have a compatible integration. Keep the chat and editor integration
you know, while aicage runs the agent in its Docker container.

See [Use aicage in IDEs](IDE-Plugins) to connect an ACP-capable agent or an agent-specific IDE plugin.

## Configure a project when needed

When the agent needs extra tools, access to files outside the project, Docker, or other container settings, run this
from the project directory:

```bash
aicage <agent>
```

The setup overview saves these choices for the project. To start with the defaults, press Enter or select `OK` when
prompted:

![Overview screen](screenshots/textual/Screenshot_overview.png)

The overview brings the most common choices together in one place:

- `Agent`: the built-in or custom agent you want to run.
- `Bind Mounts`: extra host files and directories the container should be able to access.
- `Base`: the base image used for the agent image. The suggested default is best for most users.
- `Extensions`: optional local additions that install tools or request extra host shares.
- `Docker Args`: extra `docker run` arguments such as `-e`, `-p`, or `--network`.
- `Docker socket`: lets the agent use Docker on the host when you explicitly enable it.
- `OK`: saves the current project config for that agent and starts the container.

## Common project changes

### Bind mounts

Use `Bind Mounts` when the agent needs access to files or directories outside the project.

### Docker args

If something about the container startup needs adjusting, open `Docker Args` in the setup screen.

![Docker args](screenshots/textual/Screenshot_docker_args.png)

Use it for normal `docker run` arguments such as:

```bash
-e FOO=bar
-p 3000:3000
--network my-net
```

See [Docker run pass-through args](Docker-Args).

### Extensions

Extensions let you add tools on top of an existing agent image. Quick start:

![Extensions](screenshots/textual/Screenshot_extensions.png)

```bash
git clone https://github.com/aicage/aicage-custom-samples.git $HOME/.aicage-custom
```

Then rerun `aicage <agent>` and select the extension in the setup screen.
See [Extensions](Customization-Extensions).

### Docker socket access

If you want the agent to run Docker commands, enable `Docker socket` in the setup screen.

## Common scenarios

- The agent itself needs arguments:
  - Run `aicage <agent> ...` with the agent arguments after the agent name, for example
    `aicage codex resume <session-id>`.
- Software or tools are missing inside the container:
  - Add an [extension](Customization-Extensions) to install tools on top of the agent image.
- The container needs extra environment variables, ports, or network settings:
  - Set them in `Docker Args` in the setup screen.
- The agent should be able to run Docker commands:
  - Enable `Docker socket` in the setup screen.
- The container needs access to more host files:
  - Add shares in the setup screen, or use extension-provided shares.
- Networking or proxy behavior needs special handling:
  - See [Docker run pass-through args](Docker-Args) and [Host networking](Host-Networking).
- On Windows:
  - Set `git config --global core.autocrlf true` on the Windows host to avoid line-ending diffs.
- On macOS with native Docker:
  - See [Known hiccups](Known-Hiccups) for the current support caveat.
- Run into first-use setup issues:
  - See [Known hiccups](Known-Hiccups).
- Add custom tools, agents, or base images:
  - [Customization](Customization)
  - [Extensions](Customization-Extensions)
  - [Custom agents](Customization-Agents)
  - [Custom base images](Customization-Base-Images)

## Built-in agents

<!-- pyml disable line-length -->
| CLI      | Agent              | Homepage                                                                           |
|----------|--------------------|------------------------------------------------------------------------------------|
| amp      | Amp CLI            | [https://ampcode.com/docs/cli](https://ampcode.com/docs/cli)                       |
| auggie   | Auggie CLI         | [https://docs.augmentcode.com/cli](https://docs.augmentcode.com/cli)               |
| claude   | Claude Code        | [https://claude.com/product/claude-code](https://claude.com/product/claude-code)   |
| codex    | Codex CLI          | [https://developers.openai.com/codex/cli](https://developers.openai.com/codex/cli) |
| copilot  | GitHub Copilot CLI | [https://github.com/features/copilot/cli](https://github.com/features/copilot/cli) |
| droid    | Factory CLI        | [https://factory.ai/product/cli](https://factory.ai/product/cli)                   |
| gemini   | Gemini CLI         | [https://geminicli.com](https://geminicli.com)                                     |
| goose    | Goose CLI          | [https://goose-docs.ai](https://goose-docs.ai)                                     |
| kimi     | Kimi Code CLI      | [https://www.kimi.com/code](https://www.kimi.com/code)                             |
| kiro-cli | Kiro CLI           | [https://kiro.dev/cli/](https://kiro.dev/cli/)                                     |
| opencode | OpenCode           | [https://opencode.ai](https://opencode.ai)                                         |
| qwen     | Qwen Code          | [https://qwenlm.github.io/qwen-code-docs](https://qwenlm.github.io/qwen-code-docs) |
| vibe     | Mistral Vibe CLI   | [https://docs.mistral.ai/vibe/code/](https://docs.mistral.ai/vibe/code/)           |
<!-- pyml enable line-length -->

## More reading

- [Use aicage in IDEs](IDE-Plugins)
- [Customization](Customization)
- [Docker run pass-through args](Docker-Args)
- [Host networking](Host-Networking)
- [Update behavior](Updates)
- [Known hiccups](Known-Hiccups)
- [Security and trust](Security-and-Trust)
- [How it works](How-It-Works)
- [How to debug](How-To-Debug)
- [CLI options](CLI-Options)
- [Images and layers](Images)
- [Base image tooling](Base-Image-Tooling)
