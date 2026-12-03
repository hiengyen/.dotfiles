# Diagram → PPTX Integration

Embed generated diagram PNG files into a PowerPoint presentation using `pptxgenjs`.

> **Prerequisite**: Read the main `pptx` SKILL.md (and pptxgenjs.md) for full rules.  
> **Critical**: Always read both the diagram SKILL.md *and* this file before generating combined output.

---

## Overview

When a user wants diagrams embedded in a PowerPoint presentation:

1. Generate diagram PNG(s) with Python (see diagram SKILL.md)
2. Use `pptxgenjs` to create slides with `addImage()`
3. Present the `.pptx` file

---

## Setup

```bash
npm install -g pptxgenjs
```

---

## Basic Slide with Diagram

```javascript
const pptxgen = require('pptxgenjs');
const prs = new pptxgen();

// --- Slide theme ---
prs.layout = 'LAYOUT_16x9';  // 10" × 5.63"

const COLORS = {
  bg:      '1E2761',   // dark navy background
  accent:  '4A90D9',   // blue accent
  white:   'FFFFFF',
  light:   'E8EAF0',
};

// --- Title Slide ---
const titleSlide = prs.addSlide();
titleSlide.background = { color: COLORS.bg };
titleSlide.addText('Project Documentation', {
  x: 0.5, y: 1.8, w: 9, h: 1.2,
  fontSize: 40, bold: true, color: COLORS.white,
  align: 'center'
});
titleSlide.addText('System Architecture & Design', {
  x: 0.5, y: 3.1, w: 9, h: 0.6,
  fontSize: 18, color: COLORS.light,
  align: 'center'
});

// --- Diagram Slide (full-width image) ---
const archSlide = prs.addSlide();
archSlide.background = { color: 'FFFFFF' };

// Slide title
archSlide.addText('System Architecture', {
  x: 0.3, y: 0.15, w: 9.4, h: 0.6,
  fontSize: 24, bold: true, color: COLORS.bg
});
// Accent bar under title
archSlide.addShape(prs.ShapeType.rect, {
  x: 0.3, y: 0.75, w: 9.4, h: 0.06,
  fill: { color: COLORS.accent }
});

// Diagram image — center on slide
archSlide.addImage({
  path: '/home/claude/diagram_arch.png',
  x: 0.3,     // inches from left
  y: 0.9,     // inches from top
  w: 9.4,     // width in inches
  h: 4.4,     // height in inches (maintain aspect ratio from figsize)
});

// Optional caption
archSlide.addText('Figure 1: Overall System Architecture', {
  x: 0.3, y: 5.2, w: 9.4, h: 0.3,
  fontSize: 10, italic: true, color: '888888', align: 'center'
});
```

---

## Diagram + Text Layout (Split Slide)

```javascript
const splitSlide = prs.addSlide();
splitSlide.background = { color: 'F8F9FA' };

splitSlide.addText('Data Flow', {
  x: 0.3, y: 0.15, w: 9.4, h: 0.55,
  fontSize: 22, bold: true, color: COLORS.bg
});

// Left: diagram (60% width)
splitSlide.addImage({
  path: '/home/claude/diagram_flow.png',
  x: 0.3, y: 0.85, w: 5.8, h: 4.5,
});

// Right: bullet points (40% width)
splitSlide.addText([
  { text: 'Key Points\n', options: { bold: true, fontSize: 14, color: COLORS.bg } },
  { text: '• Client sends requests via HTTPS\n', options: { fontSize: 12 } },
  { text: '• API Gateway validates JWT tokens\n', options: { fontSize: 12 } },
  { text: '• Services communicate via gRPC\n', options: { fontSize: 12 } },
  { text: '• All data persisted in PostgreSQL\n', options: { fontSize: 12 } },
  { text: '• Redis used for session caching\n', options: { fontSize: 12 } },
], {
  x: 6.4, y: 0.85, w: 3.3, h: 4.5,
  valign: 'top', color: '333333'
});
```

---

## Multiple Diagram Slides (Template Function)

```javascript
function addDiagramSlide(prs, title, imagePath, caption, figW, figH) {
  const slide = prs.addSlide();
  slide.background = { color: 'FFFFFF' };

  slide.addText(title, {
    x: 0.3, y: 0.15, w: 9.4, h: 0.55,
    fontSize: 22, bold: true, color: '1E2761'
  });
  slide.addShape(prs.ShapeType.rect, {
    x: 0.3, y: 0.68, w: 9.4, h: 0.05,
    fill: { color: '4A90D9' }
  });

  // Auto-size: fit within 9.4 × 4.4 inches, preserve aspect
  const maxW = 9.4, maxH = 4.4;
  const aspect = figH / figW;
  let imgW = maxW, imgH = maxW * aspect;
  if (imgH > maxH) { imgH = maxH; imgW = maxH / aspect; }
  const imgX = 0.3 + (maxW - imgW) / 2;

  slide.addImage({ path: imagePath, x: imgX, y: 0.8, w: imgW, h: imgH });

  if (caption) {
    slide.addText(caption, {
      x: 0.3, y: 5.25, w: 9.4, h: 0.28,
      fontSize: 10, italic: true, color: '888888', align: 'center'
    });
  }
  return slide;
}

// Usage:
addDiagramSlide(prs, 'System Architecture', '/home/claude/diagram_01.png', 'Fig 1: Architecture', 14, 9);
addDiagramSlide(prs, 'Sequence Diagram',    '/home/claude/diagram_02.png', 'Fig 2: Auth Flow',    14, 10);
addDiagramSlide(prs, 'Database Schema',     '/home/claude/diagram_03.png', 'Fig 3: ERD',          14, 9);
```

---

## Image Sizing: figsize → Slide Inches

PowerPoint slides are **10" × 5.63"** (16:9). Available content area with 0.3" margins: **9.4" × 4.9"**.

| `figsize` in Python | Aspect Ratio | Recommended slide size |
|---|---|---|
| `(14, 9)` | 0.643 | w=9.4, h=6.0 → use h=4.5 |
| `(12, 8)` | 0.667 | w=9.4, h=6.3 → use h=4.5 |
| `(14, 10)` | 0.714 | w=8.4, h=6.0 → fit to h |
| `(10, 6)` | 0.600 | w=9.4, h=5.6 → use h=4.5 |

Always use the `addDiagramSlide` helper which auto-fits.

---

## Save Output

```javascript
prs.writeFile({ fileName: '/mnt/user-data/outputs/presentation_with_diagrams.pptx' })
  .then(() => console.log('Done'))
  .catch(err => console.error(err));
```

---

## Design Tips for Diagram Slides

- **Dark title slides, light content slides** — "sandwich" structure
- **One diagram per slide** — never cram two diagrams on one slide
- **Always add a caption** — helps audience understand at a glance
- **Consistent slide title style** — same font size, position, color across all slides
- **Add a conclusions slide** after the last diagram summarizing key takeaways
