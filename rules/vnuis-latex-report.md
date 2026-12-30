---
name: vnuis-latex-report
description: >-
  Presentation-only VNU-IS LaTeX report formatting rule. Point to and activate
  when the user mentions @vnuis-latex-report or asks to write, format, or
  compile an academic LaTeX/PDF report.
---

# VNU-IS LaTeX Report Rule (`@vnuis-latex-report`)

When the user mentions this rule or asks to write, format, or compile a LaTeX
or PDF academic report:

1. Read and follow the global skill at
   `~/.gemini/config/skills/vnuis-latex-report/SKILL.md`
   (`%USERPROFILE%\.gemini\config\skills\vnuis-latex-report\SKILL.md` on Windows).
2. Strictly enforce presentation rules only (Times New Roman, zero `&` in prose
   and captions, no unauthorized bold/italic inside body text or table data cells,
   black and white basic tables, `small bold italic` captions, rounded `codebox`
   blocks, single citation per spot, and visual PDF preview QA) without imposing
   any fixed topic or Table of Contents from another course.
3. Always ask upfront for any missing Report Title / Course ID, Team Member
   details (Page 2), and Cover Logo selection before generating `.tex` files.
