# aicage wiki

Run AI coding agents in Docker with a clean separation between your host and the agent runtime.

## Start here

- [How it works](How-It-Works)
- [Images and layers](Images)
- [Update behavior](Updates)
- [Customization entry point](Customization)
- [Docker run pass-through args](Docker-Args)
- [How to debug](How-To-Debug)

## Quick usage

```bash
pipx install aicage

cd /path/to/project
```

Use one of these commands:

```bash
aicage claude
aicage codex
aicage copilot
aicage droid
aicage gemini
aicage goose
aicage opencode
aicage qwen
```

`aicage` mounts your project and your agent config into a container that already has a full dev toolchain and the agent.

You can also add your own custom agents. See [Customization](Customization).

## Built-in agents

| CLI      | Agent              | Homepage                                                                           |
|----------|--------------------|------------------------------------------------------------------------------------|
| claude   | Claude Code        | [https://claude.com/product/claude-code](https://claude.com/product/claude-code)   |
| codex    | Codex CLI          | [https://developers.openai.com/codex/cli](https://developers.openai.com/codex/cli) |
| copilot  | GitHub Copilot CLI | [https://github.com/features/copilot/cli](https://github.com/features/copilot/cli) |
| droid    | Factory CLI        | [https://factory.ai/product/cli](https://factory.ai/product/cli)                   |
| gemini   | Gemini CLI         | [https://geminicli.com](https://geminicli.com)                                     |
| goose    | Goose CLI          | [https://block.github.io/goose](https://block.github.io/goose)                     |
| opencode | OpenCode           | [https://qwenlm.github.io/qwen-code-docs](https://qwenlm.github.io/qwen-code-docs) |
| qwen     | Qwen Code          | [https://opencode.ai](https://opencode.ai)                                         |
