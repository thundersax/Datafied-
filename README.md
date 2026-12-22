# Datafied-

Connect IQ project for a Garmin tactix 7 AMOLED, compiled by GitHub Actions.

- `cfgprobe/` is the test app. It shows a settings value, a launch counter, memory and the Connect IQ version.
- `.github/workflows/build.yml` installs the SDK, compiles with device id `epix2pro51mm`, and uploads `CfgProbe.prg`.

## Secrets (Settings > Secrets and variables > Actions)

| Name | What it is |
|---|---|
| `GARMIN_USERNAME`, `GARMIN_PASSWORD` | A Garmin account used only to download the SDK and device files. Use a separate account, not your main one. |
| `CIQ_AGREEMENT_HASH` | Hash of the Garmin SDK agreement. Leave empty on the first run: the run stops and prints the agreement and its hash. Read it, and if you accept, save the hash here. |
| `DEV_KEY_B64` | Optional. Base64 of your `developer_key.der`. Without it each run signs with a new throwaway key. |

## Get the file

1. Actions > Build CfgProbe > Run workflow.
2. Open the finished run, download `CfgProbe-prg` under Artifacts, unzip it.
3. Copy `CfgProbe.prg` to `GARMIN\Apps` on the watch over USB (MTP).

Never commit `*.der` or `*.pem` files. This repository is public.
