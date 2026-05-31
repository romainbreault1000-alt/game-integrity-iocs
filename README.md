# Game Integrity IOC Collection

Curated **indicators of compromise** for cheat-adjacent tooling — hashes, mutexes, pipes, driver names. Updated from lab teardowns.

[![License: MIT](https://img.shields.io/badge/License-MIT-purple.svg)](LICENSE)

## Structure

```
iocs/
  drivers/     — suspicious .sys names + signer notes
  usermode/    — loader families (mutex/pipe/hash)
  kernel/      — device symlink patterns
feeds/
  combined.json — merged feed for SIEM import (starter)
tools/
  merge-iocs.ps1
```

## Usage

```powershell
.\tools\merge-iocs.ps1
# -> feeds/combined.json
```

## Format

Each entry:

```json
{
  "id": "IOC-001",
  "type": "mutex",
  "value": "Global\\\\{GUID}",
  "family": "generic-loader-b",
  "confidence": "medium",
  "source_case": "RE-002"
}
```

## Disclaimer

Research & detection only. Replace placeholder hashes with your lab samples.

## License

MIT
