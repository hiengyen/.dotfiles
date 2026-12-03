# Diagram → DOCX Integration

Embed generated diagram PNG files into a Word document using the `docx` npm library.

> **Prerequisite**: Read the main `docx` SKILL.md for full docx rules.  
> **Critical**: Always read both the diagram SKILL.md *and* this file before generating a combined output.

---

## Overview

When a user wants diagrams embedded in a Word document:

1. Generate diagram PNG(s) with Python (see diagram SKILL.md)
2. Use `docx` (npm) to create the `.docx` with `ImageRun`
3. Validate and present the file

---

## Key docx + Image Setup

```javascript
const fs = require('fs');
const path = require('path');
const {
  Document, Packer, Paragraph, TextRun, ImageRun,
  HeadingLevel, AlignmentType, PageOrientation,
  BorderStyle, WidthType
} = require('docx');

// Load diagram PNG(s)
const diagramData = fs.readFileSync('/home/claude/diagram.png');

const doc = new Document({
  sections: [{
    properties: {
      page: {
        size: { width: 12240, height: 15840 },  // US Letter
        margin: { top: 1440, right: 1440, bottom: 1440, left: 1440 }
      }
    },
    children: [
      // Title
      new Paragraph({
        heading: HeadingLevel.HEADING_1,
        children: [new TextRun({ text: "System Documentation", bold: true, size: 36 })]
      }),

      // Section heading above diagram
      new Paragraph({
        heading: HeadingLevel.HEADING_2,
        children: [new TextRun({ text: "Architecture Diagram", bold: true, size: 28 })]
      }),

      // Diagram image — CENTERED
      new Paragraph({
        alignment: AlignmentType.CENTER,
        children: [
          new ImageRun({
            data: diagramData,
            type: 'png',
            transformation: {
              width: 600,   // pixels at 96 DPI → ~6.25 inches
              height: 380,  // maintain aspect ratio
            }
          })
        ]
      }),

      // Caption below diagram
      new Paragraph({
        alignment: AlignmentType.CENTER,
        children: [
          new TextRun({
            text: "Figure 1: System Architecture Overview",
            italics: true,
            size: 18,
            color: "777777"
          })
        ]
      }),

      // Spacer
      new Paragraph({ children: [new TextRun("")] }),

      // Description text
      new Paragraph({
        children: [
          new TextRun({
            text: "The diagram above illustrates...",
            size: 24
          })
        ]
      }),
    ]
  }]
});

Packer.toBuffer(doc).then(buf => {
  fs.writeFileSync('/mnt/user-data/outputs/report_with_diagram.docx', buf);
  console.log('Done');
});
```

---

## Image Sizing Guide

The `transformation` field sets the rendered size in **screen pixels (96 DPI)**.

| Content Width | transformation.width | Looks Like |
|---|---|---|
| Full page (1" margins) | 624 | Full width |
| 3/4 page width | 468 | Large, centered |
| Half page | 312 | Medium, left or centered |
| Small inset | 200 | Thumbnail / inline |

**Aspect ratio formula:**
```javascript
// If diagram was generated at figsize=(14, 8):
// aspect = 8 / 14 = 0.571
const w = 600;
const h = Math.round(w * (8 / 14));  // = 343
```

---

## Multiple Diagrams in One Document

```javascript
function diagramSection(title, caption, imgPath, figW, figH, displayW) {
  const imgData = fs.readFileSync(imgPath);
  const displayH = Math.round(displayW * (figH / figW));
  return [
    new Paragraph({
      heading: HeadingLevel.HEADING_2,
      children: [new TextRun({ text: title, bold: true })]
    }),
    new Paragraph({
      alignment: AlignmentType.CENTER,
      children: [new ImageRun({
        data: imgData, type: 'png',
        transformation: { width: displayW, height: displayH }
      })]
    }),
    new Paragraph({
      alignment: AlignmentType.CENTER,
      children: [new TextRun({ text: caption, italics: true, size: 18, color: "777777" })]
    }),
    new Paragraph({ children: [new TextRun("")] })  // spacer
  ];
}

const doc = new Document({
  sections: [{
    properties: { page: { size: { width: 12240, height: 15840 }, margin: { top: 1440, right: 1440, bottom: 1440, left: 1440 } } },
    children: [
      new Paragraph({ heading: HeadingLevel.HEADING_1, children: [new TextRun("Technical Report")] }),
      ...diagramSection("System Architecture", "Figure 1: Overall Architecture", '/home/claude/diagram_01_arch.png', 14, 9, 590),
      ...diagramSection("Data Flow",           "Figure 2: Data Flow Diagram",   '/home/claude/diagram_02_flow.png', 12, 8, 500),
      ...diagramSection("Database Schema",     "Figure 3: ERD",                 '/home/claude/diagram_03_erd.png',  14, 9, 590),
    ]
  }]
});
```

---

## Validation

After generating, always validate:

```bash
python scripts/office/validate.py /mnt/user-data/outputs/report_with_diagram.docx
```

---

## Common Mistakes

- **Never use `\n`** in `TextRun` — use separate `Paragraph` elements  
- **Always specify `type: 'png'`** in `ImageRun`  
- **Always read the image as a Buffer** with `fs.readFileSync(path)` (not base64)  
- **Do NOT use `WidthType.PERCENTAGE`** in tables — always DXA  
- **Page size**: always set explicitly to US Letter (12240 × 15840 DXA)  
