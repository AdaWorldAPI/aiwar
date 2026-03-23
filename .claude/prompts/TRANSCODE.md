# aiwar — Transcode to Rust

Read the .qmd files in this repo. Read grid.dot. Read the data/ files.
Understand what the Python + gravis + itables code produces.

Transcode to a standalone Rust crate that renders the same outputs
without Python, without Quarto, without any external runtime.

The crate must work on its own. No dependency on marimo,
graph-notebook, kernel-protocol, q2, lance-graph, ndarray, or rs-graph-llm.

Output: a Rust crate in this repo that renders interactive graphs + tables.
Someone adds it to their Cargo.toml, they can render graph data as HTML.

Key references in the repo:
- index.qmd → what a d3 force-directed graph render looks like
- three.qmd → what a Three.js 3D graph looks like  
- table.qmd → what an interactive filterable table looks like
- grid.dot → what the graph topology looks like in DOT format
- public/ → what the rendered HTML output looks like (read these!)

Read first. Transcode. Test.
