---
name: hwhelper-paper
description: Turns paper instructions into a submission-ready APA 7 Word paper (.docx plus a PDF check copy): Times New Roman 12, double-spaced, title page, page numbers, hanging-indent references, verified free peer-reviewed sources, checked against the paper's rubric. Use when the user writes hwhelper-paper, or asks for a written paper, essay, or reflection paper assignment.
---

# hwhelper-paper

Before anything else, read `references/rules.md` and `references/workflow.md` in this skill's folder. Follow them exactly.

The assignment prompt is the text the user gave with this request.

## Type: paper

- Follow the essay writing guide where it adds to APA 7.
- Build on this week's earlier work if available and keep the student's stated position.
- Make a .docx with the code tool (python-docx, or the built-in docx skill if present): Times New Roman 12, double-spaced, 1" margins, page numbers top right, APA 7 student title page with name and date as blank bracketed placeholders, body within the page range in the prompt (default 2–3 pages; short essays often 3–4), References page with hanging indents.
- Convert to PDF (`soffice --headless --convert-to pdf`) and check the body page count and the layout. If no converter exists, say so. Deliver both files.
- Personal example optional, same as dq. With a project case, say when a source doesn't confirm how it turned out.
