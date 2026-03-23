# aiwar — Transcode to Rust (notebook-render)

Read the Python source in this repo. Understand what gravis, itables,
and Plotly do. Transcode the rendering layer to a standalone Rust crate.

The crate must work on its own. No dependency on marimo, graph-notebook,
kernel-protocol, quarto, lance-graph, ndarray, or rs-graph-llm.

## What the Python does
- index.qmd: gravis gv.d3 → force-directed 2D graph HTML (drag, zoom, hover, images)
- three.qmd: gravis gv.three → Three.js 3D graph HTML (xyz forces, rotation)
- table.qmd: itables → DataTables.js HTML (search, sort, paginate)
- iframe_figures/: Plotly → interactive chart HTML

## What the Rust crate produces
```rust
pub fn render_graph_d3(data: &GraphData, opts: &GraphOptions) -> String;
pub fn render_graph_three(data: &GraphData, opts: &Graph3DOptions) -> String;
pub fn render_table(rows: &[Row], opts: &TableOptions) -> String;
pub fn render_chart(series: &[Series], opts: &ChartOptions) -> String;
pub fn auto_render(result: &QueryResult) -> String;
```

Output: self-contained HTML. Dark cockpit theme (#0a0e17, teal accent).
JS inlined or CDN (configurable). No runtime Python dependency.

Read first. Transcode. Test.
