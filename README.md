<p align="center">
  <img src="assets/banner.svg" alt="andreimerlescu/homebrew-tap — Published by YAH SOFTWARE LLC" width="100%">
</p>

<p align="center">
  <strong>Official Homebrew Tap published by <a href="https://github.com/yahsoftware">YAH SOFTWARE LLC</a></strong><br>
  Distributing open-source Go &amp; Rust software across
  <a href="https://github.com/andreimerlescu"><code>andreimerlescu</code></a> ·
  <a href="https://github.com/playandprosper"><code>playandprosper</code></a> ·
  <a href="https://github.com/yahsoftware"><code>yahsoftware</code></a>
  <br>
  <br>
  <img src='https://counthis.app/github?repository=andreimerlescu/homebrew-tap' alt='Visitors' />
</p>

---

## Quick Start

```bash
brew tap andreimerlescu/tap
```

Install any package individually:

```bash
# Go projects (whimsical gophers)
brew install andreimerlescu/tap/lemmings
brew install andreimerlescu/tap/sovereign
brew install andreimerlescu/tap/concert      # installs concert, wpconcert, econcert + 5 companion tools
brew install andreimerlescu/tap/igo
brew install andreimerlescu/tap/bump

# Rust projects (strict crabs)
brew install --cask andreimerlescu/tap/toktail   # macOS universal Toktail.app + `toktail` CLI
brew install andreimerlescu/tap/toktail-cli      # headless CLI (Linux & servers)
brew install andreimerlescu/tap/roc
```

> **Tip:** Once tapped with `brew tap andreimerlescu/tap`, you can omit the `andreimerlescu/tap/` prefix (e.g., `brew install lemmings`, `brew install --cask toktail`, `brew install wpconcert`).

---

## Go Projects — Whimsical Gopher Wing

Playful, fast, single-binary Go tooling built for load simulation, global infrastructure orchestration, FIFO traffic queuing, runtime management, and semantic release automation.

### 1. Lemmings

<p align="center">
  <a href="https://github.com/andreimerlescu/lemmings">
    <img src="assets/lemmings.svg" alt="Lemmings — Stateful multi-protocol load testing and host capacity benchmarking tool" width="100%">
  </a>
</p>

```bash
brew install andreimerlescu/tap/lemmings
lemmings -version
```

- **Repository:** [`andreimerlescu/lemmings`](https://github.com/andreimerlescu/lemmings)
- **Version:** `v2.1.0` · **License:** Apache-2.0
- **Platforms:** macOS (`arm64`, `amd64`) and Linux (`arm64`, `amd64`) prebuilt static binaries (`--HEAD` builds from source)

---

### 2. Sovereign

<p align="center">
  <a href="https://github.com/andreimerlescu/sovereign">
    <img src="assets/sovereign.svg" alt="Sovereign — Command center for distributed multi-region Lemmings load testing" width="100%">
  </a>
</p>

```bash
brew install andreimerlescu/tap/sovereign
sovereign -version
```

- **Repository:** [`andreimerlescu/sovereign`](https://github.com/andreimerlescu/sovereign)
- **Version:** `v0.0.1`
- **Platforms:** macOS (`arm64`, `amd64`) and Linux (`arm64`, `amd64`) prebuilt static binaries (`--HEAD` builds from source)

---

### 3. Concert Suite (`concert`, `wpconcert`, `econcert` & Companion Tools)

<p align="center">
  <a href="https://github.com/andreimerlescu/concert">
    <img src="assets/concert.svg" alt="Concert Suite — FIFO waiting room reverse proxy including concert, wpconcert, econcert and companion binaries" width="100%">
  </a>
</p>

```bash
brew install andreimerlescu/tap/concert
# Or install via any companion alias (all resolve to the full 8-binary suite):
brew install andreimerlescu/tap/wpconcert
brew install andreimerlescu/tap/econcert
```

Installing `concert` compiles and installs **all 8 open-source binaries** in the Concert Suite:

| Binary | Build Tags | Role |
| :--- | :--- | :--- |
| `concert` | *(default)* | Lean HTTP/HTTPS FIFO waiting-room reverse proxy, static serving, ACME TLS, Waiting Room Studio |
| `wpconcert` | `wordpress` | `concert` + pure-stdlib FastCGI (`php-fpm`), WordPress/WooCommerce preset, anonymous GET micro-cache, `doctor`/`init` |
| `econcert` | `wordpress,enterprise` | Complete enterprise superset: edge/leaf hop mesh, HA cluster sync, RBAC/SSO/MFA, 4-chain x402 Fast-Lane & AI Agent Bidding |
| `concert-kv` | *(default)* | Pure-stdlib RESP2 key-value, pub/sub, WAL/snapshot, and HA daemon replacing Redis for shared queues |
| `concert-cache` | *(default)* | Sharded LRU page-cache daemon over `0600` Unix socket or TCP/TLS/mTLS with tag/prefix/URL purge |
| `concert-watchdog` | *(default)* | External parent-process / PID health, RSS/FD, and recovery supervisor |
| `bench-concert` | *(default)* | Origin capacity crawler (`capacity.json`) and 100k-connection fairness soak harness |
| `concert-client` | *(default)* | Reference non-custodial AI agent CLI for waiting room, NFT, direct, and 4-chain pass bidding |

- **Repository:** [`andreimerlescu/concert`](https://github.com/andreimerlescu/concert)
- **Version:** `v1.0.0` · **License:** Apache-2.0
- **Aliases:** `wpconcert`, `econcert`, `concert-kv`, `concert-cache`, `concert-watchdog`, `bench-concert`, `concert-client`

---

### 4. IGO

<p align="center">
  <a href="https://github.com/andreimerlescu/igo">
    <img src="assets/igo.svg" alt="IGO — Install and manage multiple Go toolchains cleanly" width="100%">
  </a>
</p>

```bash
brew install andreimerlescu/tap/igo
igo -v
```

- **Repository:** [`andreimerlescu/igo`](https://github.com/andreimerlescu/igo)
- **Version:** `v1.1.0` · **License:** MIT
- **Platforms:** macOS (`arm64`, `amd64`) and Linux (`arm64`, `amd64`) prebuilt binaries — installs **without** pulling in Homebrew's `go` formula so `igo` cleanly manages your Go toolchains.

---

### 5. Bump

<p align="center">
  <a href="https://github.com/andreimerlescu/bump">
    <img src="assets/bump.svg" alt="Bump — Semantic version bumper for VERSION, go.mod, package.json, Chart.yaml, and Dockerfile" width="100%">
  </a>
</p>

```bash
brew install andreimerlescu/tap/bump
bump -v
```

- **Repository:** [`andreimerlescu/bump`](https://github.com/andreimerlescu/bump)
- **Version:** `v1.1.0` · **License:** Apache-2.0
- **Platforms:** macOS (`arm64`, `amd64`) and Linux (`arm64`, `amd64`) prebuilt static binaries (`--HEAD` builds from source)

---

## Rust Projects — Strict Crab Wing

Memory-safe, hardened Rust systems software built for deterministic local AI telemetry and kernel-enforced container isolation.

### 6. Toktail

<p align="center">
  <a href="https://github.com/playandprosper/toktail">
    <img src="assets/toktail.svg" alt="Toktail — Strict Rust local AI token counter and CSV/S3 proxy via playandprosper/toktail" width="100%">
  </a>
</p>

```bash
# macOS (Apple Silicon & Intel universal Toktail.app + `toktail` CLI binary)
brew install --cask andreimerlescu/tap/toktail

# Linux or headless servers (compiled headless without desktop tray deps)
brew install andreimerlescu/tap/toktail-cli
toktail --version
```

- **Repository:** [`playandprosper/toktail`](https://github.com/playandprosper/toktail)
- **Version:** `v0.0.2` · **License:** Apache-2.0
- **Deliverables:** macOS Universal Cask (`Toktail.app` + `toktail` CLI shim, macOS 11 Big Sur+) and `toktail-cli` headless formula.

---

### 7. roc

<p align="center">
  <a href="https://github.com/andreimerlescu/roc">
    <img src="assets/roc.svg" alt="roc — Strict Rust CLI running AI coding agents inside disposable Docker containers with MCP gateway" width="100%">
  </a>
</p>

```bash
brew install andreimerlescu/tap/roc
roc --version
```

- **Repository:** [`andreimerlescu/roc`](https://github.com/andreimerlescu/roc)
- **Version:** `v0.1.5` · **License:** Apache-2.0
- **Platforms:** macOS (`arm64`, `amd64`) and Linux (`arm64`, `amd64`) prebuilt binaries (`--HEAD` builds from source)

---

## Catalog Overview

| Package | Kind | Lang | Version | Installed Binaries / App | Upstream Repository | License |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `lemmings` | Formula | Go | `2.1.0` | `lemmings` | [`andreimerlescu/lemmings`](https://github.com/andreimerlescu/lemmings) | Apache-2.0 |
| `sovereign` | Formula | Go | `0.0.1` | `sovereign` | [`andreimerlescu/sovereign`](https://github.com/andreimerlescu/sovereign) | — |
| `concert` | Formula | Go | `1.0.0` | `concert`, `wpconcert`, `econcert`, `concert-kv`, `concert-cache`, `concert-watchdog`, `bench-concert`, `concert-client` | [`andreimerlescu/concert`](https://github.com/andreimerlescu/concert) | Apache-2.0 |
| `igo` | Formula | Go | `1.1.0` | `igo` | [`andreimerlescu/igo`](https://github.com/andreimerlescu/igo) | MIT |
| `bump` | Formula | Go | `1.1.0` | `bump` | [`andreimerlescu/bump`](https://github.com/andreimerlescu/bump) | Apache-2.0 |
| `toktail` | Cask | Rust | `0.0.2` | `Toktail.app`, `toktail` | [`playandprosper/toktail`](https://github.com/playandprosper/toktail) | Apache-2.0 |
| `toktail-cli` | Formula | Rust | `0.0.2` | `toktail` (headless) | [`playandprosper/toktail`](https://github.com/playandprosper/toktail) | Apache-2.0 |
| `roc` | Formula | Rust | `0.1.5` | `roc` | [`andreimerlescu/roc`](https://github.com/andreimerlescu/roc) | Apache-2.0 |

---

## Updating & Maintenance

```bash
# Refresh tap metadata and upgrade all installed packages
brew update && brew upgrade

# Check for newer upstream GitHub releases across the tap
brew livecheck --tap andreimerlescu/tap
```

---

## Publisher

All software distributed in this tap is published by **YAH SOFTWARE LLC** across our official GitHub accounts:

- **Personal / Core Engineering:** [github.com/andreimerlescu](https://github.com/andreimerlescu)
- **Play and Prosper:** [github.com/playandprosper](https://github.com/playandprosper)
- **YAH SOFTWARE LLC:** [github.com/yahsoftware](https://github.com/yahsoftware)

Tap definitions and SVG artwork are licensed under the [Apache License 2.0](LICENSE).
