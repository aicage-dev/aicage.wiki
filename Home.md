# aicage wiki

Give coding agents your project files, not your whole computer.

`aicage` runs AI coding agents in containers while you work on the same local project files.

## Why use `aicage`?

Agents need deep access (read code, run commands, install dependencies).
Their built-in safety checks are naturally limited.

Running agents in containers gives a hard boundary – with `aicage` the experience stays the same.

- Work with the same project files as the agent
- Configure shared folders, agent images, and runtime options
- Same paths and user inside the container[^windows-paths]
- Pre-built and tested images
- Automatic updates for agents and images

[^windows-paths]: On Windows, run `aicage` from WSL for matching paths and user. Native Windows paths are mounted under
`/mnt/<drive>` and the container runs as `root`.

See [Why cage agents?](#why-cage-agents) for the full rationale.

## Built-in agents

Use one of these builtin CLI agents or [add your own](Customization).

<!-- pyml disable line-length,no-inline-html -->
<!-- markdownlint-disable line-length -->
<table>
  <tr>
    <td>
      <a href="https://ampcode.com/docs/cli" aria-label="Amp CLI"><img src="https://raw.githubusercontent.com/aicage/aicage/main/assets/agent-logos/amp.svg" alt="" height="20" style="vertical-align: middle;"></a>
      <a href="https://ampcode.com/docs/cli">Amp CLI</a> · <code>amp</code>
    </td>
    <td><a href="https://docs.augmentcode.com/cli">Auggie CLI</a> · <code>auggie</code></td>
    <td>
      <a href="https://claude.com/product/claude-code" aria-label="Claude Code"><img src="https://raw.githubusercontent.com/aicage/aicage/main/assets/agent-logos/claude.svg" alt="" height="20" style="vertical-align: middle;"></a>
      <a href="https://claude.com/product/claude-code">Claude Code</a> · <code>claude</code>
    </td>
  </tr>
  <tr>
    <td>
      <a href="https://developers.openai.com/codex/cli" aria-label="Codex CLI"><img src="https://raw.githubusercontent.com/aicage/aicage/main/assets/agent-logos/codex.svg" alt="" height="20" style="vertical-align: middle;"></a>
      <a href="https://developers.openai.com/codex/cli">Codex CLI</a> · <code>codex</code>
    </td>
    <td><a href="https://github.com/features/copilot/cli">GitHub Copilot CLI</a> · <code>copilot</code></td>
    <td><a href="https://factory.ai/product/cli">Factory CLI</a> · <code>droid</code></td>
  </tr>
  <tr>
    <td>
      <a href="https://goose-docs.ai" aria-label="Goose CLI"><img src="https://raw.githubusercontent.com/aicage/aicage/main/assets/agent-logos/goose.svg" alt="" height="20" style="vertical-align: middle;"></a>
      <a href="https://goose-docs.ai">Goose CLI</a> · <code>goose</code>
    </td>
    <td><a href="https://kiro.dev/cli/">Kiro CLI</a> · <code>kiro-cli</code></td>
    <td>
      <a href="https://opencode.ai" aria-label="OpenCode"><img src="https://raw.githubusercontent.com/aicage/aicage/main/assets/agent-logos/opencode.svg" alt="" height="20" style="vertical-align: middle;"></a>
      <a href="https://opencode.ai">OpenCode</a> · <code>opencode</code>
    </td>
  </tr>
  <tr>
    <td width="190">
      <a href="https://qwenlm.github.io/qwen-code-docs" aria-label="Qwen Code"><img src="https://raw.githubusercontent.com/aicage/aicage/main/assets/agent-logos/qwen.svg" alt="" height="20" style="vertical-align: middle;"></a>
      <a href="https://qwenlm.github.io/qwen-code-docs">Qwen Code</a> · <code>qwen</code>
    </td>
    <td>
      <a href="https://docs.mistral.ai/vibe/code/" aria-label="Mistral Vibe CLI"><img src="https://raw.githubusercontent.com/aicage/aicage/main/assets/agent-logos/mistral.svg" alt="" height="20" style="vertical-align: middle;"></a>
      <a href="https://docs.mistral.ai/vibe/code/">Mistral Vibe CLI</a> · <code>vibe</code>
    </td>
    <td></td>
  </tr>
</table>
<!-- markdownlint-enable line-length -->
<!-- pyml enable line-length,no-inline-html -->

## Quick start

Install:

```bash
pipx install aicage
```

### First run

In your project directory, start the agent you want to use:

```bash
aicage <agent>
```

Accept the setup choices, then sign in or confirm that the agent is already signed in.

> - Prefer file-based credential storage or API keys; keyring-based auth does not work.
> - If sign-in fails, sign in with the agent on the host, then try again.

## Change a project's setup

Run `aicage <agent>` from the project directory to change the agent's container setup. Your IDE uses the saved
project configuration.

### Configuration menu

After `aicage <agent>` starts, you will see this setup overview:

![Overview screen](https://raw.githubusercontent.com/aicage/aicage/main/assets/screenshots/textual/Screenshot_overview.svg)

- `Configuration Scope`: use `Global` or `Directory tree` to reuse settings.
- `Bind Mounts`: extra host files and directories the container should be able to access.
- `Extensions`: optional local additions that install tools or request extra host shares.
- `Docker Args`: extra `docker run` arguments such as `-e`, `-p`, or `--network`.
- `Base`: the base image used for the agent image. The suggested default is best for most users.
- `Docker socket`: lets the agent use Docker on the host when you explicitly enable it.
- `OK`: saves the current project config for that agent and starts the container.

## Common project changes

### Bind mounts

Use `Bind Mounts` when the agent needs access to files or directories outside the project.

### Docker args

To adjust how the container starts, open `Docker Args` in the setup screen.

![Docker args](https://raw.githubusercontent.com/aicage/aicage/main/assets/screenshots/textual/Screenshot_docker_args.svg)

Use it for normal `docker run` arguments such as:

```bash
-e FOO=bar
-p 3000:3000
--network my-net
```

See [Docker run pass-through args](Docker-Args).

### Extensions

Extensions let you add tools on top of an existing agent image. Quick start:

![Extensions](https://raw.githubusercontent.com/aicage/aicage/main/assets/screenshots/textual/Screenshot_extensions.svg)

```bash
git clone https://github.com/aicage/aicage-custom-samples.git $HOME/.aicage-custom
```

Then rerun `aicage <agent>` and select the extension in the setup screen.
See [Extensions](Customization-Extensions).

### Docker socket access

If you want the agent to run Docker commands, enable `Docker socket` in the setup screen.

## Common scenarios

- First-use setup issues:
  - See [Known hiccups](Known-Hiccups).
- On Windows:
  - Set `git config --global core.autocrlf true` on the Windows host to avoid line-ending diffs.
- Pass arguments to the agent:
  - `aicage <agent> resume <session-id>`
- Share additional host folders:
  - Use `Shares` or extension-provided shares in the setup UI.
- Use SSH or GnuPG credentials in the coding agent:
  - Select `SSH keys` or `GnuPG keys` in `Bind Mounts`. See [SSH and GnuPG](SSH-and-GnuPG).
- Use proxies:
  - `aicage` forwards `HTTP_PROXY`, `HTTPS_PROXY`, `ALL_PROXY`, and `NO_PROXY`.
  - See [CLI options](CLI-Options).
- Use host networking, proxy or custom networks:
  - See [Host networking](Host-Networking).
- On macOS with native Docker:
  - See [Known hiccups](Known-Hiccups) for the current support caveat.
- Add custom tools, agents, or base images:
  - [Customization](Customization)
  - [Extensions](Customization-Extensions)
  - [Custom agents](Customization-Agents)
  - [Custom base images](Customization-Base-Images)

## Why cage agents?

You should not have to choose between approving every small step and giving an agent access to your whole computer.

Agent restrictions and approval prompts get in the way of real work. But turning them off gives the agent access to
everything your user account can read or change, far beyond the project.

`aicage` gives the agent a container with your project files and only the extra access you choose. The rest of your
computer stays out of reach.

## More reading

- [IDE setup (README)](https://github.com/aicage/aicage#use-aicage-in-your-ide)
- [Customization](Customization)
- [Docker run pass-through args](Docker-Args)
- [Host networking](Host-Networking)
- [SSH and GnuPG](SSH-and-GnuPG)
- [Update behavior](Updates)
- [Known hiccups](Known-Hiccups)
- [Security and trust](Security-and-Trust)
- [How it works](How-It-Works)
- [How to debug](How-To-Debug)
- [CLI options](CLI-Options)
- [Images and layers](Images)
- [Base image tooling](Base-Image-Tooling)
