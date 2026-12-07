# kvantpreta

**Quantum-ready libre suite** — declarative post-quantum signature verification for Guix (and friends).

> Vi estas en la ĉambro. This suite makes "quantum ready" a property of the package graph, not an optional README step.

## What this is

A Guix channel + helpers that enforce **hard-fail** post-quantum signature verification using **Sequoia `sqv`**.

- Install the suite → the build refuses to succeed unless the PQC signature verifies.
- Other projects can compose with the `with-pqc-verified-source` procedure to earn a Qimono "quantum-ready" badge with minimal effort.
- Designed as a backend that can expose an MCP-style check endpoint for frontends (including Kotlin/Android).

## Status

Early skeleton. First Guix channel for the Qimono fleet.

## Quick start (once the channel is ready)

```scheme
;; ~/.config/guix/channels.scm
(cons (channel
        (name 'kvantpreta)
        (url "https://github.com/qimono-repos/kvantpreta.git")
        (branch "main"))
      %default-channels)
```

Then:

```bash
guix pull
guix install kvantpreta-suite
```

## Verification tool

We use **`sequoia-sqv`** (not the full `sq`):

- Lightweight, purpose-built for signature verification
- Stateless (no keystore)
- Modern replacement for `gpgv`
- Perfect for package build phases

## Public key / artifacts

Planned options (in order of preference for v0):

1. Embedded key material in the package definition (simplest, offline-friendly)
2. Fetch from a well-known URL (Hostinger VPS mirror)
3. User-provided keyring (advanced)

## MCP-style check

A small procedure / future endpoint:

```
/kvantpreta check quantum ready
→ "this app suite uses sequoia-sqv"
```

## License

GPL-3.0-or-later (planned)
