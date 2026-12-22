# Load

A lightweight Luau module loader that requires modules, runs a selected method, and reports the results.

## Installation

Add Load to your project's `wally.toml`:

```toml
[dependencies]
Load = "itsmecement/load@1.1.0"
```

Then run:

```sh
wally install
```

## Usage

Input and Output:
```luau
Load(
    modules: { ModuleScript },
    method: string,
    config: {
        ignoredSuffixes: { string }?, -- default: {".bak", ".backup}
        timeout: number? -- default: 5
    }?, -- default: (exists the table data included)
    verbose: boolean? -- default: false
): () -> ({
    loaded: { ModuleScript },
    failed: { ModuleScript },
})
```

## Notes
- Timed-out module threads continue running in the background; Luau does not provide a way to cancel a running `require()` thread. (22-12-2026)
