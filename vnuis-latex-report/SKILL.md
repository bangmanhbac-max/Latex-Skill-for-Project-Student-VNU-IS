---
name: vnuis-latex-report
description: >-
  Presentation-only LaTeX formatting, PDF compilation, visual preview, and Overleaf
  packaging skill for academic reports. Enforces Times New Roman, black and white
  basic tables, rounded syntax highlighted code boxes, zero ampersands in
  prose/captions, single citations, and automated PDF QA without imposing any
  course topic or chapter outline. Activate whenever the user asks to write,
  reformat, or compile a LaTeX or PDF project report for any course.
---

# VNU-IS LaTeX Report Presentation Standard (Formatting Only)

This skill governs **report presentation, typography, LaTeX layout, compilation,
and PDF preview ONLY**. It never dictates subject matter, technical claims, or a
fixed Table of Contents. Always take the project's actual topic, chapter outline,
experiments, and source files from the active workspace or user draft, and apply
strictly the presentation rules below.

## Step 1: Collect Mandatory Report Details First

Before drafting any `.tex` files, ask the user for any missing items below (skip
items already explicitly provided in the prompt):

1. **Report Title and Course Metadata**:
   - Report label (e.g., `FINAL PROJECT REPORT` or `MIDTERM REPORT`)
   - Project title / topic name
   - Course name and course ID (e.g., `INS321203`, `INS313701`)
   - Advisor / Lecturer name, Class, Academic Year / Semester, Submission Date
   - Report language (English or Vietnamese) and target page length (optional)
2. **Group and Team Member Information** (placed on standalone Page 2, NOT the cover):
   - Group name or number (if applicable)
   - Each member's Student ID, Full Name, Task/Role (optional), and Contribution percentage (e.g., `100%` each or custom split)
3. **Cover Logo Selection**:
   - Ask which logo to place on the cover:
     - Option A: Bundled crisp default VNU-IS logo (`resources/vnuis_logo.png`)
     - Option B: Custom local logo image provided by the user
     - Option C: No logo

Wait for the user's answers before generating files whenever these details are unknown.

## Step 2: Enforce Strict Formatting and Style Rules

Apply every rule below across all generated `.tex` files:

1. **Single Font Family (100% Times New Roman)**:
   - Use [main_template.tex](./resources/main_template.tex) so both `pdflatex` (`tgtermes` + `newtxmath` + `[T1,T5]`) and `xelatex` (`Times New Roman` / `texgyretermes`) render cleanly with full Vietnamese diacritics support. Alias `\sfdefault` and `\ttdefault` to `\rmdefault`.
2. **No Ampersand (`&`) in Report Content**:
   - NEVER use `&` or `\&` anywhere in prose, headings, titles, captions, footnotes, cover metadata, or bibliography entries (write `and` / `và` instead).
   - Use bare `&` strictly as LaTeX column separators inside `tabular` or `longtable` rows (or language syntax inside `codebox` listings).
3. **No Unauthorized Bold or Italic Formatting**:
   - NEVER use `\textbf`, `\textit`, or `\emph` in body paragraphs or table data cells.
   - Reserve bold strictly for cover labels, headings, and table header rows; keep all Figure and Table captions in `small, bold, italic` (configured globally via `\captionsetup{font={small,bf,it},labelfont={bf,it},textfont={bf,it}}`).
4. **Paragraph Flow and No Broken Hyphenation**:
   - Set `\setlength{\parindent}{0pt}`, `\setlength{\parskip}{6pt}`, `\usepackage[none]{hyphenat}`, `\hyphenpenalty=10000`, and `\exhyphenpenalty=10000` so no paragraph has uneven first-line indents and no word breaks mid-line.
   - Write well-structured prose paragraphs rather than fragmented bullet lists wherever practical.
   - Avoid English compound hyphens in prose, headings, and captions (write `link state`, `end to end`, `on chain`, `self transfer`, `cold start`, `Z score`, `ROC AUC`); keep hyphens strictly inside monospace `\texttt{...}` identifiers, CLI flags, hostnames, or established protocol names (`IS-IS`).
5. **Single Citation Per Reference Spot**:
   - Never group multiple keys in one `\cite{...}` call (always write `\cite{single_key}`, never `\cite{a,b}`). Match every entry cleanly to `references.tex`.
6. **Basic Black-and-White Tables and Top-Aligned Floats**:
   - Use clean black-and-white grid borders (`|L{...}|` / `|C{...}|`) checked to fit within `14.3cm`–`15.5cm` printable width without overlapping text.
   - Keep `\@fptop=0pt`, `\raggedbottom`, and `\FloatBarrier` (where needed between sections) so float-only pages snap to the top margin instead of leaving giant centered whitespace gaps.
7. **Front Matter Structure (`cover.tex` + `frontmatter.tex`)**:
   - Cover page ([cover_template.tex](./resources/cover_template.tex)): Double border frame, institution header, chosen logo, report label, title, course line below title, centered metadata table, footer city/date.
   - Page 2: Standalone centered Team/Group Member Contributions table (`i`).
   - Page 3: Standalone centered `Abstract` (`ii`).
   - Auto-generated `Contents`, `List of Figures`, `List of Tables`, and `List of Abbreviations` with centered headings pulled cleanly near the top (`\cftbefore*titleskip{-18pt}`) and compact spacing so LOF/LOT do not spill 1–2 orphan lines onto extra pages.
8. **Code Boxes, Walkthroughs, and Screenshots**:
   - Wrap all source code or CLI blocks inside `\begin{codebox}{<Language>} ... \end{codebox}` (`tcolorbox` + `listings` rounded light-tint frame with syntax highlighting, configured in [main_template.tex](./resources/main_template.tex)), and explain code logic thoroughly.
   - Include real project screenshots uncropped (`width=0.92\textwidth` to `0.95\textwidth`). For any scene requiring user capture, insert `\screenshotplaceholder{Title}{Detailed capture steps}` rather than inventing or omitting steps silently.

## Step 3: Compile, Audit, Visually Preview PDF, and Package

1. Write the report inside a clean project subfolder (e.g., `<workspace>/report/`), copying the selected logo to `images/` and scaffolding from [main_template.tex](./resources/main_template.tex) and [cover_template.tex](./resources/cover_template.tex).
2. Run the automated audit, dual-engine compilation (`pdflatex` 3 passes + `xelatex` 2 passes), and Overleaf ZIP packager:
   ```powershell
   powershell -ExecutionPolicy Bypass -File "C:\Users\ADMIN\.gemini\config\skills\vnuis-latex-report\scripts\build_and_audit.ps1" -ReportDir "<workspace>\report" -OutputZip "<workspace>\report_overleaf.zip"
   ```
3. Confirm output prints:
   - `PDFLATEX_EXITS: 0 0 0` and `XELATEX_EXITS: 0 0`
   - `ERRORS:0 UNDEF:0`
   - `AMP_PROSE:0 FORMAT_HITS:0 MULTI_CITES:0`
   - `ZIP_ENTRIES:<N> BACKSLASH_ENTRIES:0`
4. **Mandatory Visual PDF Preview Inspection**:
   - Inspect generated pages directly via `read_file` with `DocumentOptions: { ContentLayers: ["page_image"], MediaResolution: "low" }` (checking cover, Page 2 contributions, Abstract, TOC/LOF/LOT, chapter transitions, tables, code boxes, plots/figures, Conclusion, and References).
   - Fix any visual defect found (awkward page breaks, split short code boxes, clipped legends, half-empty float pages, spillover 1–2 line lists) and re-run Step 3 before finishing.
5. Deliver clickable `file:///` links to both the compiled PDF (for direct in-IDE preview) and the Overleaf `.zip` archive, noting clearly any remaining `\screenshotplaceholder` frames if user screenshots are still pending.
