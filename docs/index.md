# dotdoc

Make Graphviz drawings a navigable part of your Zensical documentation: nodes link to their API entries, with previews on hover.

```python exec="on" html="1" source="material-block" result="html"
import graphviz

from dotdoc import autoref, graph_html

drawing = graphviz.Digraph(graph_attr={"rankdir": "LR"}, node_attr={"shape": "box"})
drawing.node("autoref", URL=autoref("dotdoc.html.autoref"))
drawing.node("graph_html", URL=autoref("dotdoc.html.graph_html"))
drawing.edge("autoref", "graph_html")

print(graph_html(drawing))
```

Hover over a node's name to preview its API entry, and click it to go there.

!!! warning "Only tested with Hamilton and Zensical"

    dotdoc was written to link drawings of [Apache Hamilton](https://hamilton.apache.org/) DAGs to their API entries in documentation built with [Zensical](https://zensical.org), and that is the only setting it has been tested in.
    Its core, `graph_html`, does not depend on Hamilton, and may well work elsewhere, but that has not been tried.
    If you'd like to use it with Sphinx, MkDocs 2, or anywhere else, please [open an issue](https://github.com/jmarshrossney/dotdoc/issues), or better still a pull request.

## Installation

=== "uv"

    ```sh
    uv add dotdoc
    ```

=== "pip"

    ```sh
    pip install dotdoc
    ```

Rendering needs Graphviz's `dot` program, from your system's package manager.
For Apache Hamilton DAGs, see [Hamilton](hamilton.md).

## In a notebook

End a notebook cell with a `Graph`, and marimo or Jupyter shows the drawing as `graph_html` draws it:

```python
from dotdoc import Graph

Graph(drawing, controls=True)
```

A marimo notebook exported to Markdown with [marimo-md-export](https://github.com/jmarshrossney/marimo-md-export) keeps the drawing in the page as HTML, so its links and colours work there too.
In the marimo editor itself, `controls` buttons do nothing, since marimo removes their handlers.
