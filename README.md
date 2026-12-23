# MiHound CLI for mihomo · Homebrew tap

[MiHound](https://github.com/DINGDANGMAOUP/mihound) (formerly **mihomo-rs**) manages mihomo (Clash.Meta) proxy services from the terminal. This tap supports macOS and Linux on ARM64 and x86-64.

[中文安装指南](https://github.com/DINGDANGMAOUP/mihound/blob/main/README_CN.md#安装-cli) · [从 mihomo-rs 迁移](https://github.com/DINGDANGMAOUP/mihound/issues/205) · [CLI downloads](https://github.com/DINGDANGMAOUP/mihound/releases/latest)

## Install

```sh
brew install dingdangmaoup/mihound/mihound
mihound --version
```

The [formula](Formula/mihound.rb) installs the `mihound` command. To manage an existing mihomo controller, use its API address and set `MIHOMO_SECRET` through your secret manager if required.

```sh
export MIHOMO_CONTROLLER=http://127.0.0.1:9090
mihound service info
mihound proxy groups
```

Use your controller port in place of `9090`. For a fresh setup, follow [Start a local core](https://github.com/DINGDANGMAOUP/mihound#start-a-local-core).

## Upgrade the CLI

```sh
brew update
brew upgrade dingdangmaoup/mihound/mihound
```

`mihound version update` downloads and selects the **mihomo core** for the next start. The [Rust SDK](https://crates.io/crates/mihound) has its own release schedule. Check the installed CLI version with `mihound --version`.

## Migrate from mihomo-rs

The [old formula](https://github.com/DINGDANGMAOUP/homebrew-mihomo-rs) stays at 2.2.1. Install MiHound alongside it, then check the local data directory and running process before starting another core.

```sh
brew list --versions mihomo-rs mihound
mihound config path --json
mihound service status
```

If the status says `Legacy`, follow the [handover instructions](https://github.com/DINGDANGMAOUP/mihound/issues/205). Keep `mihomo-rs` until all scripts and startup jobs use `mihound`.
