# Ajna Mainnet Subgraph

This repository contains the Ajna Protocol subgraph for Ethereum mainnet, based on the
[BuiltByMom/ajna-subgraph](https://github.com/BuiltByMom/ajna-subgraph) with modifications
for mainnet deployment.

## Prerequisites

```bash
npm install
```

## Build

```bash
npm run codegen
npm run build
```

## Deployment

```bash
npx graph deploy ajna-mainnet --version-label v0.0.4
```

## Changes from upstream

- Configured for Ethereum mainnet with correct contract addresses
- Fixed null pointer bug in `handleTransferLP` (line 462 in base-pool.ts):
  Changed `Account.load(transferLP.owner)!` to `loadOrCreateAccount(transferLP.owner)`
  to handle cases where the old owner account doesn't exist
