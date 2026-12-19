# Maelys Homebrew tap

Homebrew formulae for Maelys tools. Works on macOS and Linux.

```sh
brew trust maelys-dev/tap
brew install maelys-dev/tap/mcp-runtime
```

The first line is needed once. Since version 6.0.0, Homebrew loads a formula
from a tap other than its own only when you trust it. `brew install
maelys-dev/tap/NAME` trusts the formula `NAME` and nothing else, so it is
refused when that formula depends on another one of this tap, or when `NAME`
is an alias:

```
Error: Refusing to load formula ... from untrusted tap maelys-dev/tap.
```

Trusting the tap covers all its formulae, now and later: Homebrew will run
the code they contain. To trust less, name each formula it asks for with
`brew trust --formula maelys-dev/tap/NAME`. `brew untrust maelys-dev/tap`
takes the trust back. See [Tap Trust](https://docs.brew.sh/Tap-Trust).

`mcp-runtime` builds from source and installs the `maelys-mcp` host, the static
library `libmaelys_mcp.a`, and the public headers. See the project at
https://github.com/maelys-dev/mcp-runtime
