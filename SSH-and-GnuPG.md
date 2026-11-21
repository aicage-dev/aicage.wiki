# SSH and GnuPG

Aicage can let your coding agent use your SSH and GnuPG credentials - without the agent seeing your private keys.

Select `SSH keys` or `GnuPG keys` in `Bind Mounts`.

## Protected keys

To use passphrase-protected keys, run `aicage <agent>` in an interactive terminal and complete the unlock prompt.  
Do this once before non-interactive runs like in IDE plugins. Enter an empty passphrase to skip that protected key.

The passphrase prompts come from SSH or GnuPG and look different from the Aicage menu.  
Aicage never receives or retains passphrases.

## What is shared with the coding agent

- **SSH:** the SSH socket, plus read-only SSH configuration, known-hosts entries, public keys, and SSH certificates.
- **GnuPG:** the GnuPG socket, plus public keyrings, trust data, and configuration.

Through the sockets, the coding agent can use the private keys without access to their files.

## How SSH/GPG keys reach your coding agent

### Direct host socket — Linux and macOS

Aicage shares host sockets directly when available.

![Direct SSH and GnuPG socket sharing](assets/diagrams/ssh-and-gnupg-direct.svg)

### Credential container — Windows and fallback

On Windows, credential containers create sockets in Docker volumes.  
This is also the fallback on Linux and macOS when host sockets are unavailable.

Aicage uses one credential container and volume per host user and protocol, shared by all agent containers.

The volumes only share the sockets; they contain no keys or passphrases.

![SSH and GnuPG credential container sharing](assets/diagrams/ssh-and-gnupg-credential-container.svg)

> **Why Windows needs credential containers:**  
> SSH/GnuPG agents on Windows use named pipes, which are not visible to Docker in WSL.
