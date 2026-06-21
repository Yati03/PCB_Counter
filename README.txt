# Counter (PragmaDev RTDS Project)

Generated C code from a PragmaDev RTDS Studio SDL model implementing a simple counter process.

## Overview

- **Process:** `pCounter` — a single SDL state machine in state `idle`.
- **Signals handled:**
  - `add` — increments the counter.
  - `subtract` — decrements the counter (guarded so it never goes below 0).
  - `reset` — sets the counter back to 0.
  - `ask` — sends the current `value` of the counter back to the environment.

## Files

- `pCounter.c` / `pCounter.h` — generated process implementation and header.
- `bCounter.h`, `sCounter.h` — generated supporting headers (block/system level).
- `RTDS_*.c/.h/.o` — RTDS runtime and code-generation support files (messages, environment, tracing, TCP client, command interpreter, etc.).
- `RTDS_gen.ini` / `RTDS_gen.inf` — RTDS code generation configuration and state/message/process mappings.
- `Makefile` — builds the project with `mingw32-g++`, producing `sCounter.exe`.
- `sCounter.exe` — compiled simulator executable.
- `.rtds_data/` — RTDS-internal association data linking generated source back to the SDL model.

## Building

```
make
```

Requires MinGW (`mingw32-g++`) and the PragmaDev RTDS/Studio installation referenced by `RTDS_HOME` and the template paths in the `Makefile`.

## Notes

This code is auto-generated from an SDL diagram (RTDS Studio) and is intended to be regenerated from the model rather than hand-edited. `RTDS_mrproper` (via `make RTDS_mrproper`) removes all generated files.
