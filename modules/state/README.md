# State

State is a reusable state utility for Roblox experiences, currently distributed as a Roblox model.

## Installation

### Wally

Add the package to your project's `wally.toml`:

```toml
[dependencies]
State = "itsmecement/state@1.0.0"
```

Install dependencies with:

```sh
wally install
```

The package entry point is provided by the `src/init.rbxm` model. Rojo supports Roblox model files as project inputs; the included `default.project.json` maps the package source tree.

### Manual

Download [`src/init.rbxm`](./src/init.rbxm) and insert it into your experience using Roblox Studio.

## API

The implementation is stored inside the binary Roblox model. To avoid documenting method names or behavior inaccurately, this page does not invent constructor or method signatures.

## Compatibility

- Built for Roblox Studio and Luau.
- Intended to be required from a server or client script according to the needs of your experience.

## License

MIT. See the repository's [`LICENSE`](../../LICENSE).
