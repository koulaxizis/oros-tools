# orOS tools

Engines that orOS (useoros.online) downloads only when a person asks for them, served from GitHub Pages at
`https://koulaxizis.github.io/oros-tools/`. orOS checks every file by size and SHA-256 before it keeps it
(Settings › System › Tools › Without internet), so a changed file here is never used until orOS's own
`packs.json` names its new hash.

Nothing large is stored in git: `tools/fetch.sh` downloads each pinned upstream release, checks its SHA-256
against `tools/files.txt`, and the Pages workflow publishes the result. A file whose hash differs stops the
deploy.

| Path | What | Upstream | Licence | Used by |
|---|---|---|---|---|
| `pandoc/3.14/pandoc.wasm` | Pandoc 3.14 compiled to WebAssembly (unchanged) | npm `pandoc-wasm` 1.2.0 (github.com/pandoc/pandoc-wasm) | GPL-2.0-or-later; source: https://github.com/jgm/pandoc/tree/3.14 and https://github.com/pandoc/pandoc-wasm | Converter: any document to another format |
| `magick/0.0.47/magick.wasm` | ImageMagick 7.1.2 compiled to WebAssembly, 32-bit build (unchanged) | npm `@imagemagick/magick-wasm` 0.0.47 (github.com/dlemstra/magick-wasm) | ImageMagick License (Apache-2.0 style); bundled libraries under their own licences | Converter: any picture to another format |

Planned (self-contained OS study ΑΥΤ-3): ffmpeg.wasm single-thread LGPL build (built in CI from source),
Pyodide (Python in Pad notebooks), Typst (PDF).

GPL/LGPL: the files are unchanged upstream builds; the links above give the corresponding source. orOS
itself stays MIT and only talks to these programs through files, in a sandboxed worker.

Designed with <3 by Christos Koulaxizis (koulaxizis.gr). Assisted by Lumo. Audited by Claude.
