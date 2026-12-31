# Install Tailpack with Homebrew

[Tailpack](https://github.com/crosswind-labs/tailpack) selects Tailwind classes by
component export. It runs locally without Node.js or a Rust toolchain.

```sh
brew install crosswind-labs/tap/tailpack
tailpack demo
```

The demo builds a catalog and deletes its temporary source files. It then
checks that the catalog still selects the same classes. To see why a button’s
hover style is included, save the example in a new directory and trace the class.

```sh
tailpack demo --output sample
tailpack explain 'hover:bg-blue-700' --entry hero --config sample/tailpack.json
```

## Supported systems

Homebrew installs the native executable for macOS or Linux on arm64 or x86-64.
Linux requires glibc 2.34 or newer. For Windows and other installation options,
see the [Tailpack guide](https://github.com/crosswind-labs/tailpack#readme).

Each [native release](https://github.com/crosswind-labs/tailpack/releases)
lists the archives and their SHA-256 checksums in `manifest.json`. Homebrew
checks the downloaded archive against the digest in the [formula](Formula/tailpack.rb).
The license is in `$(brew --prefix tailpack)/LICENSE`. Third-party notices
and source archives are in `$(brew --prefix tailpack)/share/tailpack`.

## Update or remove

```sh
brew upgrade tailpack
brew test tailpack
```

Run `brew uninstall tailpack` to remove the executable.
