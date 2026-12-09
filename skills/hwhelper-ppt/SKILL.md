---
name: hwhelper-ppt
description: Turns presentation instructions into a real editable .pptx deck (cover, brief content slides, references slide) with a conversational speaker-notes script on every slide, opening in PowerPoint and Google Slides. Use when the user writes hwhelper-ppt, or asks for a presentation, slide deck, PowerPoint, or slides with a script or speaker notes.
---

# hwhelper-ppt

Before anything else, read `references/rules.md` and `references/workflow.md` in this skill's folder. Follow them exactly.

The assignment prompt is the text the user gave with this request.

## Type: presentation

- Make a real editable **.pptx** with the code tool (python-pptx, or the built-in pptx skill if present). Not HTML or frontend-slides: the deck needs speaker notes and must open in PowerPoint and import into Google Slides. Use standard fonts and simple shapes so the import holds.
- Deck: cover, content slides, references slide. Brief slide text. Tie points to the week's lecture slides.
- Script in each slide's speaker notes: conversational, covers every point on its slide, 40–60 s (about 100–150 words) unless the prompt sets a time. No discussion questions at the end.
- Bracketed placeholders for personal details. Slide citations use the author's name, not the video title. Activity slides (e.g. quizzes) need no citations.
- Group work: build only the student's slide range, compare with the group paper if available and flag mismatches, and list 3–5 likely Q&A questions with short answers in the chat output.
- Also show all scripts in chat (or as a .md file) for rehearsal.
