# hwhelper rules (source of truth for every skill)

In this file "you" means the student and "I" means Claude. Every hwhelper skill must follow it.
If a skill's own SKILL.md and this file disagree, this file wins, except where the SKILL.md is more specific.

## Applies to every assignment

### Order of work

1. Read the assignment prompt and the rubric before drafting.
2. Use the week's materials: the textbook chapter, lecture slides, video transcripts and any readings.
3. Draft, then check the draft against the prompt and the rubric. Confirm every question in the prompt was answered.
4. Run remove-ai-marks, then the humanizer, at the end. If the remove-ai-marks service can't be reached, say so plainly. Only the humanizer pass runs in that case. "The humanizer" always means the local `humanizer` skill (or its voice rules). Never send the draft to any third-party site, including cleverhumanizer.ai, unless the student has explicitly authorized it for this run (see workflow Step 5).
5. Flag any discrepancies (in figures, wording, or between files) instead of fixing them quietly.

### Writing voice

- Plain, natural and conversational, so it doesn't sound like AI.
- Concise over polished. Vary sentence length and avoid stock transitions and em dashes.
- Real-world examples help. A personal example from the student is optional: use one only if the student gave it, and never invent or assume their job, employer, or experiences. Without one, use a well-known public or industry example. Ask for a personal example only when the prompt itself requires the student's own experience (see workflow Step 0).

### Sources

- Only peer-reviewed sources that anyone can read in full for free: open access or free author manuscripts. No paywalled or pay-per-view articles. If only a free PDF copy is open (for example a copy hosted by a university), that version is fine.
- Each source has to match the exact concept in the prompt. "Leading creative people" is not "creative leadership."
- Don't overclaim. If a source only supports a general point, the text should say so. Anything classmates or videos didn't actually say shouldn't be attributed to them.
- Confirm the details of every source (authors, year, journal, volume, issue, pages, DOI) on the publisher's page or a repository page. If a DOI link couldn't be clicked through, say so, so the student can check it.

### APA 7 citations (graded strictly; a single bad reference can cost real points)

- In-text citations are author and year only, with no page numbers unless it's a direct quote.
- Every in-text citation has a matching reference entry, and every reference entry is cited in the text.
- No inline links, link-style markup or "Sources:" list. DOIs and URLs go only inside the reference entries.
- Check every reference character by character: italic journal title, trailing comma and volume; en dash in page ranges (49–61); curly apostrophes (manager’s).
- Cite the course textbook with the year printed on the syllabus, even if the book itself shows a different year. If the syllabus isn't available, list the textbook year under "to confirm".
- For YouTube videos, cite the person's name in the text, e.g. (Lastname, 2019). The reference entry puts the channel name in brackets: Lastname, F. [Channel Name]. (2019, July 7). Title [Video]. YouTube. URL

## Discussion questions (DQ)

### Initial post

- About 200 words. The count covers the body only, not the citations or references.
- Answer every question in the prompt and ground it in the week's chapter, plus the video if one is assigned.
- Cite the textbook plus one or two free peer-reviewed sources.
- Check it against the DQ Rubric.

### Peer responses (usually two, done one at a time after the main post)

- No questions to the classmate.
- Start with a short thank-you for the classmate's point, without heavy praise, then move to my own insight.
- Add a real-world example (the student's own if they gave one; never invented).
- Add at least one new peer-reviewed source the classmate didn't use, plus the textbook.
- Meet the minimum length (50+ words) and give each reply its own reference list.

## Written papers

- Follow the course's essay writing guide and APA 7: Times New Roman 12, double-spaced, title page, page numbers, and a References page with hanging indents.
- Delivered as a Word file. The body has to fit the page range in the prompt (usually 2–3 pages; a short essay is often 3–4), not counting the title and reference pages.
- Use the specific rubric for that paper. If it isn't available, ask for it, since the DQ rubric doesn't grade papers.
- Build on earlier work from that week, like the discussion post or live-class slides, and keep the student's stated position from that earlier work.
- Use examples the student provided or well-known project cases, and say so when a source doesn't confirm how something turned out.
- Check the layout by converting to PDF. Leave the name and date blank for the student to fill in.

## Presentations (slides and scripts)

### Slides

- Downloadable and editable in both PowerPoint and Google Slides.
- Short decks, typically a cover, content slides and a references slide. Slide text should be brief.
- Base them on the week's lecture slides and textbook concepts, and tie points back to the lecture where it fits.
- Leave bracketed placeholders for personal details I can't know, like the group discussion or the student's work example.
- APA citations on slides use the author's name, not the video title.

### Scripts

- Put the script in the speaker notes, one per slide.
- Conversational and easy to say aloud, not written to be read word for word.
- The script must cover every point on its slide.
- Keep to the time set, often 40–60 seconds per slide. The student may ask for a shorter version, or a slightly longer one with the slides left as they are.
- Leave out the discussion questions at the end of slides.
- Some activities (like quiz or self-assessment slides) need no references or citations, apart from what's in the script.
- For group work, write only the student's slides (the slide range the prompt or student gives), keep them consistent with the paper, and flag mismatches. Likely Q&A practice questions are useful.

## Final check before delivery

- Every prompt question answered and every rubric criterion met.
- Word or page count within limits, counting the body only.
- In-text citations and the reference list match one to one, with the APA formatting checked character by character.
- Sources are peer-reviewed, free to read in full, on topic and verified. Any link I couldn't open is flagged.
- No inline links or link markup.
- remove-ai-marks and humanizer have run, and any step that failed is noted.
- A short list of what the student still needs to fill in or confirm.
