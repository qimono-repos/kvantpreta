# AGENTS.md — working on kvantpreta

This repository is the **quantum-ready libre suite** for Qimono.

## Core principles

1. **Hard fail** — if the post-quantum signature does not verify, the build/activation must fail.
2. **Declarative** — users should not need extra manual commands. Adding the package or service is enough.
3. **Composable** — expose helpers (e.g. `with-pqc-verified-source`) so other developers can opt into the Qimono quantum-ready badge with minimal effort.
4. **Minimal attack surface** — prefer `sequoia-sqv` over the full `sq` tool.
5. **Guix-first** — the primary delivery vehicle is a Guix channel. Other package managers are secondary.

## Current goal of this chat / iteration

- Use `sequoia-sqv` as the verification tool.
- Ship a working Guix channel skeleton with a custom build phase that calls `sqv`.
- Provide a small Guile procedure users can call to re-verify later.
- Prepare for an MCP-style check endpoint that returns the quantum-ready status.

## Key files to touch

- `.guix-channel` — channel metadata
- `kvantpreta/packages/suite.scm` — main package definition with verification phase
- `kvantpreta/packages/verify.scm` — helper procedures (`with-pqc-verified-source`, check procedure)
- `README.md` — user-facing docs

## Next steps after this skeleton

1. Generate a real signing key and produce a first signed artifact.
2. Implement the actual `sqv` call inside the build phase.
3. Decide key distribution (embed vs VPS).
4. Add a minimal service type for activation-time re-check (optional).
5. Document the "Qimono badge" criteria for other repositories.
6. Expose a simple check script / future MCP endpoint.

## Style

- Scheme / Guile for Guix code.
- Clear comments explaining *why* a phase or procedure exists.
- Prefer small, focused modules.
