# hwhelper workflow (common pipeline)

Run these steps in order. "Chat" means claude.ai inside a course Project; "Claude Code" means the course folder is the current directory.

## Step 0: Inputs gate (the only place you may stop and ask)

- **Prompt/instructions: required.** If none was given with this request, ask for it and stop.
- **Rubric:** look in this order and use the first hit:
  1. Pasted or attached in this chat.
  2. **Chat:** Project knowledge, any file whose name or content is a rubric. **Claude Code:** `<course>/rubrics/`, then any file under the course folder (cwd) with "rubric" in its name. When found outside `rubrics/`, you must create `<course>/rubrics/` if needed (`mkdir -p`) and `cp` the file into it before drafting, then say so in the Flags.
  - Match the type: the DQ rubric for dq and peer-response; for paper and ppt, the rubric for that specific assignment (match words from the prompt and the file name).
  - Paper with no paper-specific rubric: ask once (the DQ rubric does not grade papers). Other types with no rubric: ask once; if the student says go ahead, proceed and flag it.
  - In chat, when a rubric came only as a chat attachment, tell the student to add it to Project knowledge so next time needs no upload (you cannot save it there yourself).
- **Personal input:** you know nothing about the student. Never invent or assume their job, employer, experiences, group, or opinions.
  - A personal example is optional for every type. If the student included one with the prompt or in an attachment, use it. Otherwise don't ask: use a well-known public or industry example, and add one line under "to fill in" saying a personal example could be swapped in.
  - Ask for personal input only when the prompt itself requires it (e.g. "describe a time you...", "reflect on your experience", a group's discussion points, or the student's slide range in group work) and it wasn't provided. That ask joins the single batched question below.
- **The question lists only what is required and missing** (prompt, rubric, personal input the prompt demands). Do not add optional extras (earlier work, essay guide, a personal example) to it; those go in the final to-confirm list.
- **Batch every blocker into one question.** Never ask anything else during the run. If nothing required is missing, ask nothing.

## Step 1: Gather materials (all optional, never block)

Chat attachments win over Project knowledge or files.

- **Course textbook** (cite it with the year on the syllabus, per rules): Project knowledge in chat, the course folder in Claude Code. Read only the chapter matching the week or the concept. If it isn't available, cite it only for points you can genuinely ground and flag that the chapter wasn't read.
- **Essay writing guide:** Project knowledge, or `<course>/rubrics/` / any file with "guide" in its name in Claude Code.
- **Lecture slides and transcripts:** optional. In chat they come as attachments or Project knowledge; in Claude Code from the week folder (the week named in the prompt, else the highest-numbered `week*` folder). If the prompt mentions a video and no transcript is available, proceed and say in the final checklist that adding the transcript would improve the answer.
- **Video transcripts:** if the prompt mentions a video and no transcript was given, and the video is on YouTube with a link in the prompt, fetch its transcript from the link (Claude Code: `yt-dlp --skip-download --write-auto-sub --sub-format vtt`, or the `youtube_transcript_api` Python package, or a web fetch of the transcript; chat: the code tool or web fetch if the sandbox can reach YouTube). If it can't be fetched, proceed and flag it. Cite the speaker, never the video title.
- **Earlier work this week** (to keep the student's position consistent): use it if it is in this conversation, attached, or (Claude Code) in `<week>/hwhelper/`. If it isn't available for a paper or ppt, proceed and add "paste your DQ post to keep the position consistent" to the to-confirm list.

## Step 2: Find and verify sources

Use web search and fetch. Each source must be peer-reviewed, free in full, and on the exact concept. Open the publisher or repository page and confirm authors, year, journal, volume, issue, pages, DOI. Record any DOI that would not open. Fewer solid sources beat more.

## Step 3: Draft

Write per the type section of the SKILL.md and the voice rules in `rules.md`.

## Step 4: Self-check

Check against the prompt and rubric: each prompt question → where answered; each rubric criterion → how met. Fix gaps now.

## Step 5: Clean

- **remove-ai-marks:** if the `remove-ai-marks` skill is available, use it. It needs its HTTP service (`WATERMARKS_SERVICE_URL`, default `http://127.0.0.1:8765`), which the chat sandbox normally can't reach. Try it once; if it can't be reached, say so plainly.
- **Local fallback, always run** (with the code tool): strip zero-width and other invisible Unicode (U+200B–U+200F, U+2060–U+2064, U+FEFF, U+00AD, U+202A–U+202E, U+2066–U+2069) from the text, and clear the author, last-modified-by, and generator metadata in any .docx/.pptx produced. Report which of the two ran. Don't ask about its optional rewrite layer: the humanizer is the rewrite.
- **Humanizer:** then apply the `humanizer` skill if available; if not, apply its intent from the voice rules in `rules.md` and say the skill wasn't available.
- **Clever AI Humanizer (optional, explicit opt-in, needs a browser tool):** only if the student has authorized sending the draft to this third-party site, paste the **body text only** (never the references, title page or citations' formatting) into https://cleverhumanizer.ai, pick the "Clear & Structured" style, click "Humanize AI" and use the result in place of the body. After each humanization round, run the site's AI detector on the humanized body. If the displayed score is 20% or higher, repeat until the score is below 20% or 3 total rounds have run; then report the last score actually displayed, or say it stayed at 20% or above. Never state a score you did not read from the page. Meaning and every citation must survive: Step 6 re-checks them. Otherwise skip this step and flag that the optional humanizer was not run.

## Step 6: Final check after cleaning

The humanizer can break citations and counts. Rerun the "Final check before delivery" list in `rules.md`, especially body-only word/page count, in-text ↔ reference 1:1, APA character by character (italic journal title and volume, en dash in page ranges, curly apostrophes, textbook year matches the syllabus), no inline links, no em dashes.

## Step 7: Deliver, in this order

1. The ready-to-paste text (dq, peer-response) or the downloadable files (paper, ppt). In Claude Code, also save to `<week>/hwhelper/`.
2. **Checks:** word/page count; rubric table (criterion → how met), one line each.
3. **Sources:** each reference with "verified on <page>" or "DOI didn't open, please check".
4. **Flags:** discrepancies, missing materials, remove-ai-marks/humanizer status.
5. **To fill in / confirm:** short list (name, date, bracketed placeholders, items to add to Project knowledge).
