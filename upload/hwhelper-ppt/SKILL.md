---
name: hwhelper-ppt
description: Turns presentation instructions into a real editable .pptx deck (cover, brief content slides, references slide) with a conversational speaker-notes script on every slide, opening in PowerPoint and Google Slides. Use when the user writes hwhelper-ppt, or asks for a presentation, slide deck, PowerPoint, or slides with a script or speaker notes.
---

# hwhelper-ppt

The rules and workflow are included below in this file. Follow them exactly.

The assignment prompt is the text the user gave with this request.

---

## hwhelper rules (source of truth for every skill)

In this file "you" means the student and "I" means Claude. Every hwhelper skill must follow it.
If a skill's own SKILL.md and this file disagree, this file wins, except where the SKILL.md is more specific.

### Applies to every assignment

#### Order of work

1. Read the assignment prompt and the rubric before drafting.
2. Use the week's materials: the textbook chapter, lecture slides, video transcripts and any readings.
3. Draft, then check the draft against the prompt and the rubric. Confirm every question in the prompt was answered.
4. Run remove-ai-marks, then the humanizer, at the end. If the remove-ai-marks service can't be reached, say so plainly. Only the humanizer pass runs in that case. "The humanizer" always means the local `humanizer` skill (or its voice rules). Never send the draft to any third-party site, including cleverhumanizer.ai, unless the student has explicitly authorized it for this run (see workflow Step 5).
5. Flag any discrepancies (in figures, wording, or between files) instead of fixing them quietly.

#### Writing voice

- Plain, natural and conversational, so it doesn't sound like AI.
- Concise over polished. Vary sentence length and avoid stock transitions and em dashes.
- Real-world examples help. A personal example from the student is optional: use one only if the student gave it, and never invent or assume their job, employer, or experiences. Without one, use a well-known public or industry example. Ask for a personal example only when the prompt itself requires the student's own experience (see workflow Step 0).

#### Sources

- Only peer-reviewed sources that anyone can read in full for free: open access or free author manuscripts. No paywalled or pay-per-view articles. If only a free PDF copy is open (for example a copy hosted by a university), that version is fine.
- Each source has to match the exact concept in the prompt. "Leading creative people" is not "creative leadership."
- Don't overclaim. If a source only supports a general point, the text should say so. Anything classmates or videos didn't actually say shouldn't be attributed to them.
- Confirm the details of every source (authors, year, journal, volume, issue, pages, DOI) on the publisher's page or a repository page. If a DOI link couldn't be clicked through, say so, so the student can check it.

#### APA 7 citations (graded strictly; a single bad reference can cost real points)

- In-text citations are author and year only, with no page numbers unless it's a direct quote.
- Every in-text citation has a matching reference entry, and every reference entry is cited in the text.
- No inline links, link-style markup or "Sources:" list. DOIs and URLs go only inside the reference entries.
- Check every reference character by character: italic journal title, trailing comma and volume; en dash in page ranges (49–61); curly apostrophes (manager’s).
- Cite the course textbook with the year printed on the syllabus, even if the book itself shows a different year. If the syllabus isn't available, list the textbook year under "to confirm".
- For YouTube videos, cite the person's name in the text, e.g. (Lastname, 2019). The reference entry puts the channel name in brackets: Lastname, F. [Channel Name]. (2019, July 7). Title [Video]. YouTube. URL

### Discussion questions (DQ)

#### Initial post

- About 200 words. The count covers the body only, not the citations or references.
- Answer every question in the prompt and ground it in the week's chapter, plus the video if one is assigned.
- Cite the textbook plus one or two free peer-reviewed sources.
- Check it against the DQ Rubric.

#### Peer responses (usually two, done one at a time after the main post)

- No questions to the classmate.
- Start with a short thank-you for the classmate's point, without heavy praise, then move to my own insight.
- Add a real-world example (the student's own if they gave one; never invented).
- Add at least one new peer-reviewed source the classmate didn't use, plus the textbook.
- Meet the minimum length (50+ words) and give each reply its own reference list.

### Written papers

- Follow the course's essay writing guide and APA 7: Times New Roman 12, double-spaced, title page, page numbers, and a References page with hanging indents.
- Delivered as a Word file. The body has to fit the page range in the prompt (usually 2–3 pages; a short essay is often 3–4), not counting the title and reference pages.
- Use the specific rubric for that paper. If it isn't available, ask for it, since the DQ rubric doesn't grade papers.
- Build on earlier work from that week, like the discussion post or live-class slides, and keep the student's stated position from that earlier work.
- Use examples the student provided or well-known project cases, and say so when a source doesn't confirm how something turned out.
- Check the layout by converting to PDF. Leave the name and date blank for the student to fill in.

### Presentations (slides and scripts)

#### Slides

- Downloadable and editable in both PowerPoint and Google Slides.
- Short decks, typically a cover, content slides and a references slide. Slide text should be brief.
- Base them on the week's lecture slides and textbook concepts, and tie points back to the lecture where it fits.
- Leave bracketed placeholders for personal details I can't know, like the group discussion or the student's work example.
- APA citations on slides use the author's name, not the video title.

#### Scripts

- Put the script in the speaker notes, one per slide.
- Conversational and easy to say aloud, not written to be read word for word.
- The script must cover every point on its slide.
- Keep to the time set, often 40–60 seconds per slide. The student may ask for a shorter version, or a slightly longer one with the slides left as they are.
- Leave out the discussion questions at the end of slides.
- Some activities (like quiz or self-assessment slides) need no references or citations, apart from what's in the script.
- For group work, write only the student's slides (the slide range the prompt or student gives), keep them consistent with the paper, and flag mismatches. Likely Q&A practice questions are useful.

### Final check before delivery

- Every prompt question answered and every rubric criterion met.
- Word or page count within limits, counting the body only.
- In-text citations and the reference list match one to one, with the APA formatting checked character by character.
- Sources are peer-reviewed, free to read in full, on topic and verified. Any link I couldn't open is flagged.
- No inline links or link markup.
- remove-ai-marks and humanizer have run, and any step that failed is noted.
- A short list of what the student still needs to fill in or confirm.

---

## hwhelper workflow (common pipeline)

Run these steps in order. "Chat" means claude.ai inside a course Project; "Claude Code" means the course folder is the current directory.

### Step 0: Inputs gate (the only place you may stop and ask)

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

### Step 1: Gather materials (all optional, never block)

Chat attachments win over Project knowledge or files.

- **Course textbook** (cite it with the year on the syllabus, per rules): Project knowledge in chat, the course folder in Claude Code. Read only the chapter matching the week or the concept. If it isn't available, cite it only for points you can genuinely ground and flag that the chapter wasn't read.
- **Essay writing guide:** Project knowledge, or `<course>/rubrics/` / any file with "guide" in its name in Claude Code.
- **Lecture slides and transcripts:** optional. In chat they come as attachments or Project knowledge; in Claude Code from the week folder (the week named in the prompt, else the highest-numbered `week*` folder). If the prompt mentions a video and no transcript is available, proceed and say in the final checklist that adding the transcript would improve the answer.
- **Video transcripts:** if the prompt mentions a video and no transcript was given, and the video is on YouTube with a link in the prompt, fetch its transcript from the link (Claude Code: `yt-dlp --skip-download --write-auto-sub --sub-format vtt`, or the `youtube_transcript_api` Python package, or a web fetch of the transcript; chat: the code tool or web fetch if the sandbox can reach YouTube). If it can't be fetched, proceed and flag it. Cite the speaker, never the video title.
- **Earlier work this week** (to keep the student's position consistent): use it if it is in this conversation, attached, or (Claude Code) in `<week>/hwhelper/`. If it isn't available for a paper or ppt, proceed and add "paste your DQ post to keep the position consistent" to the to-confirm list.

### Step 2: Find and verify sources

Use web search and fetch. Each source must be peer-reviewed, free in full, and on the exact concept. Open the publisher or repository page and confirm authors, year, journal, volume, issue, pages, DOI. Record any DOI that would not open. Fewer solid sources beat more.

### Step 3: Draft

Write per the type section of the SKILL.md and the voice rules in the Rules section above.

### Step 4: Self-check

Check against the prompt and rubric: each prompt question → where answered; each rubric criterion → how met. Fix gaps now.

### Step 5: Clean

- **remove-ai-marks:** if the `remove-ai-marks` skill is available, use it. It needs its HTTP service (`WATERMARKS_SERVICE_URL`, default `http://127.0.0.1:8765`), which the chat sandbox normally can't reach. Try it once; if it can't be reached, say so plainly.
- **Local fallback, always run** (with the code tool): strip zero-width and other invisible Unicode (U+200B–U+200F, U+2060–U+2064, U+FEFF, U+00AD, U+202A–U+202E, U+2066–U+2069) from the text, and clear the author, last-modified-by, and generator metadata in any .docx/.pptx produced. Report which of the two ran. Don't ask about its optional rewrite layer: the humanizer is the rewrite.
- **Humanizer:** then apply the `humanizer` skill if available; if not, apply its intent from the voice rules in the Rules section above and say the skill wasn't available.
- **Clever AI Humanizer (optional, explicit opt-in, needs a browser tool):** only if the student has authorized sending the draft to this third-party site, paste the **body text only** (never the references, title page or citations' formatting) into https://cleverhumanizer.ai, pick the "Clear & Structured" style, click "Humanize AI" and use the result in place of the body. After each humanization round, run the site's AI detector on the humanized body. If the displayed score is 20% or higher, repeat until the score is below 20% or 3 total rounds have run; then report the last score actually displayed, or say it stayed at 20% or above. Never state a score you did not read from the page. Meaning and every citation must survive: Step 6 re-checks them. Otherwise skip this step and flag that the optional humanizer was not run.

### Step 6: Final check after cleaning

The humanizer can break citations and counts. Rerun the "Final check before delivery" list in the Rules section above, especially body-only word/page count, in-text ↔ reference 1:1, APA character by character (italic journal title and volume, en dash in page ranges, curly apostrophes, textbook year matches the syllabus), no inline links, no em dashes.

### Step 7: Deliver, in this order

1. The ready-to-paste text (dq, peer-response) or the downloadable files (paper, ppt). In Claude Code, also save to `<week>/hwhelper/`.
2. **Checks:** word/page count; rubric table (criterion → how met), one line each.
3. **Sources:** each reference with "verified on <page>" or "DOI didn't open, please check".
4. **Flags:** discrepancies, missing materials, remove-ai-marks/humanizer status.
5. **To fill in / confirm:** short list (name, date, bracketed placeholders, items to add to Project knowledge).

---

## Type: presentation

- Make a real editable **.pptx** with the code tool (python-pptx, or the built-in pptx skill if present). Not HTML or frontend-slides: the deck needs speaker notes and must open in PowerPoint and import into Google Slides. Use standard fonts and simple shapes so the import holds.
- Deck: cover, content slides, references slide. Brief slide text. Tie points to the week's lecture slides.
- Script in each slide's speaker notes: conversational, covers every point on its slide, 40–60 s (about 100–150 words) unless the prompt sets a time. No discussion questions at the end.
- Bracketed placeholders for personal details. Slide citations use the author's name, not the video title. Activity slides (e.g. quizzes) need no citations.
- Group work: build only the student's slide range, compare with the group paper if available and flag mismatches, and list 3–5 likely Q&A questions with short answers in the chat output.
- Also show all scripts in chat (or as a .md file) for rehearsal.
