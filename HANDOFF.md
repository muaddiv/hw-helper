# Hand-off: build the `hwhelper` skills (Claude chat first, Claude Code second)

You are building four Agent Skills in this repo (`assignment-helper`). Work only inside this repo. Read `shared/rules.md` first: it is the student's full rule set and the single source of truth. Do not restate it in the skills; each skill bundles a copy and adds only what is specific to its assignment type.

## Goal and where it runs

The student types the assignment prompt and gets a submission-ready draft with no back-and-forth.

**Primary: Claude chat (claude.ai), inside a Claude Project for the course.** Each skill is uploaded as its own zip (Settings → Capabilities → Skills). Course materials live in the Project's knowledge and in chat attachments. There is no course folder, nothing persists between chats except Project knowledge, and the code sandbox cannot reach the student's computer.

**Secondary: Claude Code**, loaded as a plugin from this repo, run from a course folder on disk.

Usage in chat (skills are triggered by their name and description, so the description must make these phrasings trigger reliably):

```
hwhelper-dq: list out advantages of using SWOT analysis
hwhelper-peer-response: <classmate's post pasted here>
hwhelper-paper: <paper instructions>
hwhelper-ppt: <presentation instructions>
```

In Claude Code the same skills appear as `/hwhelper:hwhelper-dq` etc.

## Files to create

```
skills/hwhelper-dq/SKILL.md
skills/hwhelper-peer-response/SKILL.md
skills/hwhelper-paper/SKILL.md
skills/hwhelper-ppt/SKILL.md
shared/rules.md                  # exists, do not rewrite
shared/workflow.md               # the common pipeline below, written once
build.sh                         # copies shared/*.md into each skill's references/ and zips each skill into dist/
.claude-plugin/plugin.json       # {"name": "hwhelper", ...} for Claude Code
.claude-plugin/marketplace.json  # local marketplace listing this plugin (source "./")
.gitignore                       # dist/ and skills/*/references/ (build output)
README.md                        # replace the stub: upload steps for chat, Project setup, Claude Code install, usage
```

`build.sh` is the only script: for each `skills/*/`, copy `shared/rules.md` and `shared/workflow.md` into `references/`, then `zip -r dist/<skill>.zip <skill>/` from inside `skills/` (the zip must contain the skill folder at its root). Each zip must be self-contained: claude.ai skills cannot read files outside their own folder.

### SKILL.md frontmatter (each skill)

```yaml
---
name: hwhelper-dq            # lowercase + hyphens, ≤64 chars
description: <≤1024 chars: what it produces + "Use when the user writes hwhelper-dq or asks for an initial discussion question / DQ post ...">
---
```

Do **not** set `disable-model-invocation`: in chat the skill only runs when Claude invokes it from the description.

Body starts with: "Before anything else, read `references/rules.md` and `references/workflow.md` in this skill's folder." Then: "The assignment prompt is the text the user gave with this request." Then the type-specific section below. Keep each SKILL.md short; the shared files carry the detail.

## shared/workflow.md (the common pipeline)

**Step 0: Inputs gate (the only place the skill may stop and ask).**
- Prompt/instructions: required. If none was given, ask for it and stop.
- Rubric: look in this order and use the first hit:
  1. Pasted or attached in this chat.
  2. **Chat:** Project knowledge, any file whose name or content is a rubric. **Claude Code:** `<course>/rubrics/`, then any file under the course folder (cwd) with "rubric" in its name; when found outside `rubrics/`, copy it there for next time and say so.
  - Match the type: DQ rubric for dq and peer-response; for paper and ppt, the rubric for that specific assignment (match words from the prompt and the file name).
  - Paper with no paper-specific rubric: ask once (the DQ rubric does not grade papers). Other types with no rubric: ask once; if the student says go ahead, proceed and flag it.
  - In chat, when a rubric came only as a chat attachment, tell the student to add it to Project knowledge so next time needs no upload (the skill cannot save it there itself).
- Personal input: the skills know nothing about the student. Never invent or assume their job, employer, experiences, group, or opinions.
  - A personal example is optional for every type. If the student included one with the prompt or in an attachment, use it. Otherwise don't ask: use a well-known public or industry example, and add one line under "to fill in" saying a personal example could be swapped in.
  - Ask for personal input only when the prompt itself requires it (e.g. "describe a time you...", "reflect on your experience", a group's discussion points, or the student's slide range in group work) and it wasn't provided. That ask joins the single batched question below.
  - Show the student in the README how to include an example up front: `hwhelper-dq: <prompt>. My example: <one line>`.
- Batch every blocker into **one** question. Never ask anything else during the run. If nothing required is missing, ask nothing.

**Step 1: Gather materials (all optional, never block).** Chat attachments win over Project knowledge or files.
- Course textbook (cite it with the year on the syllabus, per rules): Project knowledge in chat, the course folder in Claude Code. Read only the chapter matching the week or the concept. If it isn't available, cite it only for points you can genuinely ground and flag that the chapter wasn't read.
- Essay writing guide: Project knowledge, or `<course>/rubrics/` / any file with "guide" in its name in Claude Code.
- Lecture slides and transcripts: optional. In chat they come as attachments or Project knowledge; in Claude Code from the week folder (the week named in the prompt, else the highest-numbered `week*` folder). If the prompt mentions a video and no transcript is available, proceed and say in the final checklist that adding the transcript would improve the answer.
- Earlier work this week (needed to keep the student's position consistent): use it if it is in this conversation, attached, or (Claude Code) in `<week>/hwhelper/`. If it isn't available for a paper or ppt, proceed and add "paste your DQ post to keep the position consistent" to the to-confirm list.

**Step 2: Find and verify sources** with web search and fetch. Each one must be peer-reviewed, free in full, and on the exact concept. Open the publisher or repository page and confirm authors, year, journal, volume, issue, pages, DOI. Record any DOI that would not open. Fewer solid sources beat more.

**Step 3: Draft** per the type section and the voice rules.

**Step 4: Self-check** against the prompt and rubric: each prompt question → where answered; each rubric criterion → how met. Fix gaps now.

**Step 5: Clean.**
- remove-ai-marks: if the `remove-ai-marks` skill is available, use it. It needs its HTTP service (`WATERMARKS_SERVICE_URL`, default `http://127.0.0.1:8765`), which the chat sandbox normally can't reach. Try it once; if it can't be reached, say so plainly. In either case, run a local fallback for invisible characters with the code tool: strip zero-width and other invisible Unicode (U+200B–U+200F, U+2060–U+2064, U+FEFF, U+00AD, U+202A–U+202E, U+2066–U+2069) from the text, and clear the author, last-modified-by, and generator metadata in any .docx/.pptx produced. Report which of the two ran. Don't ask about its optional rewrite layer: the humanizer is the rewrite.
- Then apply the `humanizer` skill if available; if not, apply its intent from `rules.md` (voice rules) and say the skill wasn't available.

**Step 6: Final check after cleaning** (the humanizer can break citations and counts): rerun the "Final check before delivery" list in `rules.md`, especially body-only word/page count, in-text ↔ reference 1:1, APA character by character (italic journal title and volume, en dash in page ranges, curly apostrophes, textbook year matches the syllabus), no inline links, no em dashes.

**Step 7: Deliver** in chat, in this order:
1. The ready-to-paste text (dq, peer-response) or the downloadable files (paper, ppt). In Claude Code, also save to `<week>/hwhelper/`.
2. **Checks:** word/page count; rubric table (criterion → how met), one line each.
3. **Sources:** each reference with "verified on <page>" or "DOI didn't open, please check".
4. **Flags:** discrepancies, missing materials, remove-ai-marks/humanizer status.
5. **To fill in / confirm:** short list (name, date, bracketed placeholders, items to add to Project knowledge).

## Type-specific sections

### hwhelper-dq
- Body about 200 words (aim 190–220), body only. Answer every question in the prompt.
- Cite the textbook plus one or two free peer-reviewed sources, plus the video if assigned (cite the person, per rules).
- One concrete real-world example where it helps: the student's own if they gave one, else a well-known public or industry example.

### hwhelper-peer-response
- Input: the classmate's post. One reply per run.
- If the student's own initial post is in this conversation or attached, stay consistent with it and don't reuse its sources where avoidable.
- Short thank-you for the classmate's specific point (no heavy praise), then the student's own insight, then a work or real-world example. **No questions to the classmate.**
- At least one new peer-reviewed source the classmate didn't use, plus the textbook. 50+ words (aim 100–150). Its own reference list.

### hwhelper-paper
- Follow the essay writing guide where it adds to APA 7.
- Build on this week's earlier work if available and keep the student's stated position.
- Make a .docx with the code tool (python-docx, or the built-in docx skill if present): Times New Roman 12, double-spaced, 1" margins, page numbers top right, APA 7 student title page with name and date as blank bracketed placeholders, body within the page range in the prompt (default 2–3 pages; short essays often 3–4), References page with hanging indents.
- Convert to PDF (`soffice --headless --convert-to pdf`) and check the body page count and the layout. If no converter exists, say so. Deliver both files.
- Personal example optional, same as dq. With a project case, say when a source doesn't confirm how it turned out.

### hwhelper-ppt
- Make a real editable **.pptx** with the code tool (python-pptx, or the built-in pptx skill if present). Not HTML or frontend-slides: the deck needs speaker notes and must open in PowerPoint and import into Google Slides. Use standard fonts and simple shapes so the import holds.
- Deck: cover, content slides, references slide. Brief slide text. Tie points to the week's lecture slides.
- Script in each slide's speaker notes: conversational, covers every point on its slide, 40–60 s (about 100–150 words) unless the prompt sets a time. No discussion questions at the end.
- Bracketed placeholders for personal details. Slide citations use the author's name, not the video title. Activity slides (e.g. quizzes) need no citations.
- Group work: build only the student's slide range, compare with the group paper if available and flag mismatches, and list 3–5 likely Q&A questions with short answers in the chat output.
- Also show all scripts in chat (or as a .md file) for rehearsal.

## Acceptance tests (before reporting done)

1. `./build.sh` produces four zips in `dist/`; each zip's root is the skill folder with `SKILL.md` and `references/rules.md` + `references/workflow.md`; frontmatter names are valid (lowercase, hyphens, ≤64) and descriptions are ≤1024 chars.
2. Claude Code: in a throwaway course folder in your scratchpad (`textbook.pdf`, `DQ Rubric.md` at the top level, `week-01/` with a short transcript), run `claude --plugin-dir <this repo>` and check:
   - all four skills load;
   - `hwhelper-dq: list out advantages of using SWOT analysis` copies the rubric into `rubrics/` and delivers about 200 words with verified sources, correct APA, and no invented personal details, without asking anything;
  - `hwhelper-dq: describe a time you used SWOT analysis at work` (prompt requires personal experience, none given) asks one question for it;
   - with no prompt, it asks for one and stops;
   - the paper skill with no paper rubric asks once;
   - the ppt skill's `.pptx` opens with python-pptx and every slide has non-empty notes;
   - with `WATERMARKS_SERVICE_URL` pointing at a dead port, the output says the service couldn't be reached and the fallback and humanizer still ran.
3. You can't test claude.ai yourself: list in the README the manual steps the student should run there (upload the four zips, create the Project, add textbook and rubrics to its knowledge, run one dq).

Report which tests passed and which you couldn't run. Commit on a branch, not master.
