# homebrew-tap

Homebrew-Tap von Andreas Stein.

## Installation

Seit Homebrew 6.0 brauchen Taps außerhalb der offiziellen Organisation ausdrückliches
Vertrauen:

```sh
brew trust --cask steinandreas/tap/vp-engineering-tool
brew install --cask steinandreas/tap/vp-engineering-tool
```

Der zweite Befehl allein genügt auch — ein Install mit vollqualifiziertem Namen vertraut
dem Cask automatisch. Die erste Zeile macht es nur unabhängig von diesem Verhalten.

## Casks

| Cask | Beschreibung |
|---|---|
| `vp-engineering-tool` | Active Sourcing und Follow-ups für die Einstellung von Ingenieuren. macOS 26 oder neuer. |

Die Rezepte hier werden von den Release-Workflows der jeweiligen Projekte gesetzt, nicht
von Hand. `version` und `sha256` kommen aus dem Build, der das Archiv erzeugt hat.
