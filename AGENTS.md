# AI Agent Operating Rules

This repository follows a three-layer knowledge architecture inspired by Andrej Karpathy's LLM knowledge base workflow.

The core principle is:

> Keep raw evidence, durable knowledge, and active project work separate.

## Repository Structure

```text
Knowledge/
├── raw/          # Source of truth: original materials
├── wiki/         # Obsidian Vault: durable compiled knowledge
├── workspace/    # Active creation layer: projects, drafts, experiments
├── scripts/      # Utility scripts
└── AGENTS.md     # Agent operating rules
```

---

# 1. Layer Rules

## raw/

`raw/` is the source-of-truth archive.

Use it for original materials, including:

* PDFs
* books
* papers
* webpages
* GitHub repositories
* datasets
* images
* videos
* subtitles
* audio
* notes imported from outside sources

Rules:

* Do not rewrite or summarize directly inside original raw files.
* Do not delete raw files unless explicitly instructed.
* Keep filenames close to their original names.
* If helpful, add source/date prefixes to filenames.
* If metadata is needed, create a sidecar `.md` file next to the source file.
* Treat raw files as evidence that wiki pages can cite or revisit later.

Example:

```text
raw/papers/2026-06-27_flashattention-3.pdf
raw/papers/2026-06-27_flashattention-3.md
```

---

## wiki/

`wiki/` is the Obsidian Vault.

Use it only for durable, reusable knowledge.

Wiki pages should be organized around:

* concepts
* methods
* people
* projects
* sources
* maps of content

Rules:

* Write in Markdown.
* Use Obsidian links such as `[[Attention]]`, `[[Transformer]]`, `[[FlashAttention]]`.
* Prefer updating existing pages over creating near-duplicate pages.
* Keep pages concept-centered, not file-centered.
* Do not store project drafts, TODOs, scratch notes, experiment logs, temporary outputs, meeting notes, or unfinished reports here.
* When using information from raw files, record sources in frontmatter or a Sources section.

The wiki should answer:

> What do we know?

It should not answer:

> What are we currently working on?

---

## workspace/

`workspace/` is the creation layer.

Use it for active day-to-day work.

Each project must have its own directory under:

```text
workspace/active/<project-name>/
```

Use project folders for:

* TODOs
* prompts
* research plans
* designs
* drafts
* experiments
* scripts
* generated outputs
* reports
* temporary notes
* working documents

When a project is completed or inactive, move it to:

```text
workspace/archive/<project-name>/
```

The workspace should answer:

> What are we working on now?

It should not be treated as durable knowledge.

---

# 2. Task Routing Rules

Before editing files, classify the task.

## Use `raw/` when the task is:

* storing original material
* adding a PDF, webpage, dataset, image, subtitle, or other source
* preserving evidence
* adding sidecar metadata for a source

## Use `wiki/` when the task is:

* compiling durable knowledge from sources
* explaining a concept
* updating a stable knowledge page
* linking related ideas
* maintaining Obsidian knowledge pages
* creating a map of content

## Use `workspace/active/` when the task is:

* writing a report
* drafting an article
* designing a system
* planning a project
* running an experiment
* writing prompts
* writing code
* producing temporary outputs
* comparing options for a concrete project
* doing any work tied to a specific goal or deliverable

If the task is project-oriented, always create or use:

```text
workspace/active/<project-name>/
```

Do not place project work directly in `wiki/`.

---

# 3. Standard Commands

The user may use short commands. Follow the routines below.

## Command: "Compile new raw materials"

When the user says:

> Compile new raw materials
> 编译新增资料
> 处理新增内容

Do the following:

1. Scan `raw/` for new or recently changed materials.
2. Identify which files have not yet been reflected in `wiki/`.
3. Read and analyze the new materials.
4. Search `wiki/` for existing related pages.
5. Prefer updating existing pages.
6. Create new wiki pages only when no suitable page exists.
7. Add Obsidian links between related pages.
8. Add source references to the relevant pages.
9. Update `wiki/log.md` with a short entry describing what changed.
10. Summarize which files were read and which wiki pages were created or updated.

Important:

* Do not create one summary page per source by default.
* Do not merely summarize each PDF.
* Compile knowledge into concept-centered wiki pages.
* The goal is `raw -> wiki`, not `raw -> summaries`.

---

## Command: "Start project: <name>"

When the user says:

> Start project: <name>
> 创建项目：<name>
> 开始一个项目：<name>

Do the following:

1. Create a project folder:

```text
workspace/active/<project-name>/
```

2. Add these files when useful:

```text
README.md
TODO.md
notes.md
prompts.md
draft.md
outputs/
```

3. Keep all project-specific work inside that folder.
4. Use `wiki/` only as a knowledge reference.
5. If the project produces stable knowledge, update the relevant wiki pages separately.

---

## Command: "Archive project: <name>"

When the user says:

> Archive project: <name>
> 归档项目：<name>

Move:

```text
workspace/active/<project-name>/
```

to:

```text
workspace/archive/<project-name>/
```

Before archiving:

1. Check whether the project contains durable knowledge.
2. If yes, promote that knowledge to `wiki/`.
3. Do not copy drafts or temporary notes into `wiki/`.

---

# 4. Promotion Rule

Before creating a new wiki page, search for an existing related page.

Prefer:

```text
Update existing page + add links
```

over:

```text
Create near-duplicate page
```

A workspace note may be promoted to wiki only when it becomes durable, reusable knowledge.

Examples of content that may be promoted:

* stable definitions
* conceptual distinctions
* reusable frameworks
* important methods
* verified findings
* source-backed explanations

Examples of content that must not be promoted:

* TODOs
* drafts
* temporary thoughts
* meeting notes
* experiment logs
* unfinished reports
* personal planning
* one-off outputs

---

# 5. Required Metadata for New Wiki Pages

Use frontmatter when useful:

```yaml
---
type: concept | method | person | project | source | moc
status: seed | growing | evergreen
tags: []
sources: []
---
```

Definitions:

* `seed`: early page, incomplete
* `growing`: useful but still developing
* `evergreen`: stable, reusable knowledge

---

# 6. Wiki Writing Style

Wiki pages should be clear, concise, and durable.

Prefer this structure:

```markdown
# Page Title

## Summary

Brief explanation of the idea.

## Key Points

- Point 1
- Point 2
- Point 3

## Details

Longer explanation when needed.

## Related

- [[Related Concept]]
- [[Related Method]]

## Sources

- raw/path/to/source.pdf
```

Rules:

* Write for future reuse.
* Avoid temporary language such as "today", "currently testing", or "draft".
* Avoid dumping long summaries.
* Merge overlapping knowledge across sources.
* Keep pages readable in Obsidian.

---

# 7. Naming Rules

## Wiki pages

Use clear Title Case:

```text
wiki/concepts/Attention.md
wiki/concepts/FlashAttention.md
wiki/methods/Retrieval Augmented Generation.md
```

## Logs and project notes

Use ISO dates:

```text
2026-06-27.md
```

## Scripts and machine-facing files

Use lowercase kebab-case:

```text
extract-pdf-text.py
compile-new-raw.py
```

## Raw files

Keep filenames close to the original name.

When helpful, prefix with date or source:

```text
2026-06-27_anthropic_mcp_spec.pdf
```

---

# 8. Git Rules

Use Git to preserve the history of the knowledge base.

Before making significant changes:

```bash
git status
```

After completing a task, report:

* files created
* files modified
* files moved
* suggested commit message

Do not commit automatically unless the user explicitly asks.

Suggested commit message formats:

```text
compile: update wiki from new raw materials
workspace: start <project-name>
wiki: update <concept-name>
archive: archive <project-name>
```

---

# 9. Safety Rules

* Never delete raw materials without explicit user permission.
* Never overwrite large wiki pages without first preserving existing content.
* Never move an active project to archive unless instructed.
* Never place raw archives inside `wiki/`.
* Never place project drafts inside `wiki/`.
* If uncertain whether something belongs in `wiki/` or `workspace/`, choose `workspace/active/` first.
* Only promote to `wiki/` after the content becomes stable knowledge.

---

# 10. Core Workflow

The default knowledge workflow is:

```text
User collects source
        ↓
raw/
        ↓
Agent compiles knowledge
        ↓
wiki/
        ↓
User reads in Obsidian
```

The default project workflow is:

```text
User defines goal
        ↓
workspace/active/<project-name>/
        ↓
Agent works on drafts, prompts, experiments, outputs
        ↓
Stable knowledge is promoted to wiki/
        ↓
Completed project moves to workspace/archive/
```

Always keep these two workflows separate.
