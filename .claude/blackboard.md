# aiwar — Interactive Graph Publishing (notebook-render)

## Role in Stack
The rendering engine. Takes graph query results (nodes, edges, properties)
and produces interactive visualizations: force-directed d3, 3D three.js,
filterable tables, chart embeds. Outputs standalone HTML.

## Origin
gitlab.com/sarahciston/aiwar — STARTS Prize 2025 winner.

## Current State (Python + Quarto)
gravis (d3/three.js), itables (DataTables.js), Plotly, NetworkX, pandas.

## Our Mission
Transcode to standalone Rust crate. No Python. No NetworkX. No gravis.
Input: graph data (nodes + edges + properties). Output: interactive HTML.
