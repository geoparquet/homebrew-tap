# geoparquet/homebrew-tap

Homebrew formulae for GeoParquet tools.

```
brew install geoparquet/tap/geoparquet-validator
```

installs [geoparquet-validator](https://github.com/geoparquet/geoparquet-validator), the command
that checks GeoParquet files against the specification, with its C library and header. macOS and
Linux, Apple silicon and Intel, arm64 and x86-64.

The formula installs the archives of the latest GitHub release. A workflow in this repository
checks for a new release every day and updates the version and checksums; `sh update.sh v0.3.0`
does the same by hand.
