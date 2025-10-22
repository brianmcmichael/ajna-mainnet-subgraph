# Ajna Mainnet Subgraph

This repository stages the Ajna subgraph for Ethereum mainnet by reusing the
ABI, schema, and precompiled mapping artifacts that were recovered from IPFS.
The mapping `.wasm` files are consumed directly – there are no AssemblyScript
sources in this project.

## Prerequisites

```bash
npm install
```

## Build

```bash
npm run build
```

This runs the locally vendored version of `@graphprotocol/graph-cli`, which is
patched during `npm install` (see `scripts/apply-graph-cli-patch.sh`) to accept
precompiled WASM mappings and simply copy them into the build output.

## Deployment

**Always deploy with `npx graph ...` or `npm exec graph ...`.**

```bash
npx graph deploy ajna-mainnet --version-label v0.0.1
```

Using `npx` (or `npm exec`) guarantees that the CLI executed is the patched copy
from this project’s `node_modules`. Attempting to deploy with a global `graph`
binary will fail with an error similar to:

```
TS6054: File '<hash>.ts' not found
```

The unpatched global CLI assumes every mapping is an AssemblyScript `.ts`
source file and tries to recompile it, which breaks when only precompiled WASM
artifacts are available. Always rely on the local CLI so it can skip the
compilation step and reuse the existing binaries.
