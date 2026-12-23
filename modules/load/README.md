# Load

A lightweight module loader with timeout and execution reporting.

## Installation

Add Load to your project's `wally.toml`:

```toml
[dependencies]
Load = "itsmecement/load@1.2.0"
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
    timeout: number?, -- default: 5
    verbose: boolean? -- default: false
) :: {
    loaded: { ModuleScript },
    failed: { ModuleScript },
}
```

## Notes
- Timed-out module threads continue running in the background; Luau does not provide a way to cancel a running `require()` thread. (22-12-2026)
