# Global Documentation & HTML Aggregation Rules

When asked to write, consolidate, or aggregate documentation/READMEs into Markdown and/or HTML:

## Writing & Structure
- **Tone**: Concise, practical refresher style. Use clear headers, short focused paragraphs, tables, and code snippets that earn their place. No AI filler or run-on paragraphs.
- **Signal over trivia**: Explain the **why** behind non-obvious settings and architectural choices (e.g. why tone mapping is configured a certain way, why TX power is asymmetric, why a flag or workaround exists). Skip low-level implementation trivia that isn't actionable (like internal Linux groups, MAC addresses, or driver/firmware filenames unless needed for troubleshooting).
- **Scope**: Don't over-explain obvious things (e.g. say "main server", "RAID controller" rather than describing what each machine is). Do cover what the repo installs, settings it changes, and how backups, networking and testing are managed.
- **Opening primer**: Start with a general rundown of the repo's core tooling, written for someone who doesn't already know it:
  - How the tool works conceptually (e.g. agentless SSH push and idempotency for Ansible).
  - A core-concepts table of key terms.
  - A short annotated example taken from the real repo, not invented.
  - How configuration/variable precedence works.
  - A repo layout tree (`text` code block).
  - Common commands and useful flags.
- **Testing**: If the repo has a test harness (Docker, CI, etc.), give it its own section: what each file does, the steps the test runner performs, how to run and debug it, and how to write test-safe code (with a real example from the repo).
- **Examples**: Prefer real snippets from the repo over made-up ones; check them against the source files.
- **Navigation**: Always include a Markdown Table of Contents (H2 entries, with H3 entries nested under them).

## Markdown + Single-Page HTML Output
- Keep one canonical `.md` source (e.g. `docs/<name>.md`) and generate a **single self-contained HTML page** (`docs/index.html`): inline CSS and JS, zero external runtime dependencies, works offline via `file://`.
- **Deduplicate on migration**: When consolidating existing `.md` files into the canonical doc, delete the old `.md` files whose content was migrated (leave vendored third-party READMEs alone, and keep root `README.md` as a minimal pointer to the canonical doc and HTML page).
- Provide a stdlib-only Python build script (`docs/build.py`), plus a `make docs` target if a `Makefile` exists.
- The converter must handle: headings (H1 becomes the page title and the paragraph right after it becomes the lead/subtitle), paragraphs, bold/italic, inline code, links, fenced code blocks with a language label, tables, unordered lists, ordered lists, and horizontal rules.
- Skip the Markdown "Table of Contents" block when rendering; the HTML builds its own styled TOC from H2/H3 headings.
- **Anchors must use GitHub-style slugs**: lowercase, strip punctuation, and replace *each* space with `-` (so `"A & B"` becomes `a--b`). The Markdown TOC links and the HTML heading IDs must match.
- **Verify after building**: no duplicate heading IDs, and every HTML TOC link and Markdown TOC link resolves to a heading ID. If a headless browser is available, screenshot desktop (~1400px) and mobile (~390px) to check the layout.

## HTML Styling (`~/dev/portfolio` Dark Mode)
- Default to dark mode (`data-theme="dark"` on `<html>`), with a light/dark toggle saved in `localStorage` and applied by an inline `<head>` script before first paint.
- **Dark palette**:
  - Background `#202626` | Surface `#2b3434` | Deep/code surface `#1a1f1f` | Code title bar `#252d2d`
  - Text `#e6eff2` (primary), `#94a5ab` (secondary)
  - Accent `#7da198` (hover `#95b6ad`, soft `rgb(125 161 152 / 0.15)`)
  - Borders `rgb(230 239 242 / 0.08)` / strong `rgb(230 239 242 / 0.16)`
- **Light palette**: background `#f4f7f6`, surface `#ffffff`, surface-2 `#e2eae7`, text `#0f1d26` / `#435b66`, accent `#1b3636` (hover `#2b4f4f`, soft `#dbe7e2`).
- **Fonts**: `"Lato", system-ui, -apple-system, sans-serif` and `ui-monospace, Menlo, Consolas, monospace`.
- **Layout**:
  - Sticky blurred header with a short brand label (e.g. "Homelab" plus a small accent pill like `reference`) and a round theme toggle. Don't repeat the full H1 in the header.
  - Two-column layout on desktop (≥64rem): a sticky sidebar TOC (H3 entries indented, with the active section highlighted as you scroll) next to a ~50rem content column.
  - On mobile: a collapsible `<details>` TOC that starts **closed** and closes again after a link is tapped. Hide the sidebar.
- **Elements**:
  - H2 headings get a bottom border. Hover-only `#` heading links, shown on desktop only.
  - Code blocks: rounded card with a title bar (language label plus a **Copy** button that briefly changes to "Copied"). Set the font size (~0.85rem) and line height (~1.5) on `pre` itself, not just on `code`, to avoid double-spaced lines.
  - Tables: wrapped in a rounded container that scrolls horizontally; uppercase muted header row; first column bold and `nowrap`; inline code in cells `nowrap`; row highlight on hover.
  - Inline code: subtle filled pill with a border. List markers use the accent color.
  - A floating back-to-top button that appears after scrolling ~600px.
  - A footer noting the source file and the rebuild command (e.g. "Generated from `docs/homelab.md` · rebuild with `make docs`").
