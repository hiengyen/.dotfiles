---
name: diagram
description: "Use this skill whenever the user wants to create, visualize, or export diagrams based on a project, system, or workflow — and especially when the output needs to go into a Word document (.docx) or PowerPoint presentation (.pptx). Triggers include: 'vẽ sơ đồ', 'draw a diagram', 'architecture diagram', 'flowchart', 'sequence diagram', 'ERD', 'mind map', 'class diagram', 'Gantt chart', 'system diagram', 'database schema diagram', 'process flow', 'component diagram', 'network diagram', 'vẽ luồng', 'sơ đồ kiến trúc', 'sơ đồ luồng', 'sơ đồ quan hệ'. Always use this skill when the user mentions diagrams alongside reports, slides, docs, or presentations — it is the bridge between diagram generation and docx/pptx embedding. Use even if the user only says 'add a diagram to my doc' or 'insert a chart into slides'."
---

# Diagram Skill

Generate high-quality diagrams from project descriptions, then embed them into `.docx` or `.pptx` files using the docx and pptx skills.

## Quick Reference

| Task | Guide |
|------|-------|
| Generate PNG diagram | See **Generating Diagrams** below |
| Embed in Word (.docx) | See [docx-integration.md](references/docx-integration.md) |
| Embed in PowerPoint (.pptx) | See [pptx-integration.md](references/pptx-integration.md) |
| Diagram type recipes | See [diagram-types.md](references/diagram-types.md) |

---

## Core Workflow

```
1. Understand the project/system from the user
2. Choose the right diagram type(s)
3. Generate PNG diagram(s) with Python (matplotlib + networkx)
4. If docx/pptx output is requested → read the relevant integration reference
5. Embed diagram(s) into the document/presentation
6. Present the final file(s)
```

---

## Generating Diagrams

All diagrams are rendered to PNG using **Python + matplotlib**. This requires no browser and works fully offline.

### Standard Generator Script

Create `/home/claude/diagram_gen.py` and run it:

```python
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import matplotlib.patches as mpatches
from matplotlib.patches import FancyBboxPatch
import networkx as nx

# === CONFIG ===
OUTPUT_PATH = '/home/claude/diagram.png'
DPI = 180  # Higher = sharper when embedded in docx/pptx

# --- Your diagram code here (see diagram-types.md for recipes) ---

plt.savefig(OUTPUT_PATH, dpi=DPI, bbox_inches='tight',
            facecolor='white', edgecolor='none')
plt.close()
print(f"Saved: {OUTPUT_PATH}")
```

Run:
```bash
python3 /home/claude/diagram_gen.py
```

### Design Principles

- **White background always** — `facecolor='white'` on both fig and ax
- **High DPI** — Use 150–200 DPI for crisp results in docs/slides
- **Clear typography** — Font size 9–12pt minimum; bold for node labels
- **Color palette** — Use project-appropriate colors. Defaults:
  - Start/End nodes: `#2ECC71` (green)
  - Process nodes: `#4A90D9` (blue)
  - Decision nodes: `#E67E22` (orange)
  - Error/Warning: `#E74C3C` (red)
  - Database/Storage: `#8E44AD` (purple)
  - External system: `#95A5A6` (gray)
- **Padding** — Always call `bbox_inches='tight'` to avoid clipping
- **Arrows** — Use `ax.annotate` with `arrowstyle='->'` for clean arrows

### Node Drawing Helper

```python
def draw_node(ax, x, y, w, h, text, color='#4A90D9', 
              text_color='white', shape='rect', fontsize=10):
    """Draw a node at (x,y) center with given dimensions."""
    if shape == 'diamond':
        poly = plt.Polygon(
            [[x, y - h/2], [x + w/2, y], [x, y + h/2], [x - w/2, y]],
            facecolor=color, edgecolor='white', linewidth=2, zorder=3
        )
        ax.add_patch(poly)
    elif shape == 'cylinder':  # database
        ellipse_h = h * 0.25
        rect = FancyBboxPatch((x - w/2, y - h/2 + ellipse_h/2), w, h - ellipse_h,
            boxstyle="square,pad=0", facecolor=color, edgecolor='white', linewidth=2, zorder=3)
        ax.add_patch(rect)
        for sign in [1, -1]:
            e = mpatches.Ellipse((x, y + sign*(h/2 - ellipse_h/2)), w, ellipse_h,
                facecolor=color, edgecolor='white', linewidth=2, zorder=4)
            ax.add_patch(e)
    else:  # rect (default)
        box = FancyBboxPatch((x - w/2, y - h/2), w, h,
            boxstyle="round,pad=0.08", facecolor=color, edgecolor='white', 
            linewidth=2, zorder=3)
        ax.add_patch(box)
    # Label
    ax.text(x, y, text, ha='center', va='center', fontsize=fontsize,
            color=text_color, fontweight='bold', zorder=5,
            multialignment='center')


def draw_arrow(ax, x1, y1, x2, y2, label='', color='#555555'):
    """Draw arrow from (x1,y1) to (x2,y2)."""
    ax.annotate('', xy=(x2, y2), xytext=(x1, y1),
        arrowprops=dict(arrowstyle='->', color=color, lw=1.8),
        zorder=2)
    if label:
        mx, my = (x1+x2)/2, (y1+y2)/2
        ax.text(mx+0.1, my+0.1, label, fontsize=8, color=color, fontweight='bold')
```

---

## Choosing Diagram Types

Read **[diagram-types.md](references/diagram-types.md)** for complete recipes for each type.

| Diagram Type | Best For | Key elements |
|---|---|---|
| **Flowchart** | Processes, workflows, business logic | Boxes, diamonds, arrows |
| **Architecture** | System components & connections | Layers, services, databases |
| **Sequence** | API calls, time-based interactions | Vertical swimlanes, horizontal arrows |
| **ERD** | Database tables & relationships | Tables, PK/FK lines |
| **Mindmap** | Feature lists, brainstorming | Radial nodes from center |
| **Gantt** | Project timeline, milestones | Horizontal bars on time axis |
| **Class Diagram** | OOP code structure | Boxes with methods/attrs, inheritance lines |
| **Network** | Infrastructure, deployment | Icons/boxes, connection lines |

---

## Combining with docx / pptx

**When the user also wants a Word document:**
→ Read [references/docx-integration.md](references/docx-integration.md) and follow it.

**When the user also wants a PowerPoint presentation:**
→ Read [references/pptx-integration.md](references/pptx-integration.md) and follow it.

**Both at once:** Generate diagrams first, then embed in both outputs.

---

## Multiple Diagrams

When a project needs several diagrams (e.g., architecture + sequence + ERD):

1. Generate each to a numbered file: `diagram_01_arch.png`, `diagram_02_seq.png`, etc.
2. Keep each `figsize` consistent (e.g., all `(14, 8)`) for uniform embedding.
3. Embed in docx: one diagram per section, with a `Heading 2` title above each.
4. Embed in pptx: one diagram per slide with a title text box.

---

## Output Directory

Always save final PNG files to `/home/claude/` during generation, then copy finished docs to `/mnt/user-data/outputs/`.

---

## Known Constraints

- **No emoji in `ax.text()`** — DejaVu Sans (the default matplotlib font) does not include emoji glyphs. Using emoji in node labels or layer titles causes `UserWarning` and renders as a missing box. Use plain ASCII/Latin text only.
- **`figsize` sets aspect ratio** — Always compute `transformation.height` in docx and slide `h` in pptx from the figsize ratio to avoid distortion.
- **`bbox_inches='tight'`** — Always use this to avoid whitespace cropping issues.
- **DPI 150–200** — Use 150 for draft, 180–200 for final output.
