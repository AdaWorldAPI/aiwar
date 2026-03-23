# aiwar — notebook-render crate

## Role in Stack
The rendering layer. Interactive graph visualization + publishing.
Becomes `notebook-render` in Cargo.toml for both Bardioc and us.

## Current State
Pure Quarto site: .qmd files + Python cells + gravis d3/three.js.
Data: ODS spreadsheet + CSV + GraphViz DOT.
No Rust. No Cargo.toml. Just the rendering patterns.

## Our Mission
Transcode to a standalone Rust crate that:
1. Reads graph data (JSON, DOT, Arrow, or direct from query results)
2. Renders interactive force-directed graphs (d3/vis.js/three.js)
3. Renders interactive filterable tables (DataTables.js equivalent)
4. Renders charts (Plotly-style)
5. Produces static HTML or embeddable HTML fragments
6. Produces PDF-safe SVG snapshots of graphs

No Python. No Quarto dependency. The crate IS the renderer.

## Integration Points
- notebook-runtime (marimo) → sends cell results to render
- notebook-query (graph-notebook) → query results arrive as Arrow + graph JSON
- notebook-publish (q2) → calls render to produce HTML/PDF fragments
- Bardioc → uses this without lance-graph/ndarray
- Us → same crate, same rendering, engine underneath is invisible

## Key Patterns From Current Site
- index.qmd: force-directed d3 graph as primary page content
- three.qmd: Three.js 3D graph
- table.qmd: interactive filterable tables
- grid.dot: GraphViz DOT → full graph topology
- public/assets/: icon library (Noun Project CC BY)
