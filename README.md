# hwhelper

Four Claude skills that turn an assignment prompt into a submission-ready draft, with no back-and-forth:

| Skill | Produces |
|---|---|
| `hwhelper-dq` | Initial discussion post, about 200 words, APA 7 |
| `hwhelper-peer-response` | One reply to a classmate's post (pasted in) |
| `hwhelper-paper` | APA 7 `.docx` plus a PDF check copy |
| `hwhelper-ppt` | Editable `.pptx` with speaker-notes script on every slide |

`shared/rules.md` is the single rule set; `shared/workflow.md` is the common pipeline. `build.sh` copies both into each skill's `references/`.

## Build

```bash
./build.sh   # writes dist/hwhelper-*.zip, each self-contained
```

## Claude chat (claude.ai), primary

1. Run `./build.sh`.
2. Settings → Capabilities → Skills → upload each of the four zips in `dist/`.
3. Create a Project for the course. Add the textbook, the DQ rubric, each paper/presentation rubric, the essay writing guide and the syllabus to Project knowledge.
4. In a chat inside that Project, type e.g. `hwhelper-dq: list out advantages of using SWOT analysis`. Other forms: `hwhelper-peer-response: <classmate's post>`, `hwhelper-paper: <instructions>`, `hwhelper-ppt: <instructions>`.

The skill asks at most one batched question, and only for something required (missing prompt or rubric, or personal input the prompt demands). To include your own example up front: `hwhelper-dq: <prompt>. My example: <one line>`. The `remove-ai-marks` HTTP service is usually unreachable from the chat sandbox; the skill says so and runs a local invisible-character/metadata fallback, then the humanizer.

### Manual checks to run in claude.ai (not testable from here)

- [ ] All four zips upload without error and show as enabled skills.
- [ ] The Project holds textbook and rubrics; run one `hwhelper-dq: ...` and confirm it finds the rubric without an upload.
- [ ] Output is ~200 words, APA correct, sources open, no invented personal details.
- [ ] `hwhelper-paper` returns `.docx` + PDF; `hwhelper-ppt` returns a `.pptx` that opens in PowerPoint and Google Slides with notes on every slide.
- [ ] Final answer states the remove-ai-marks status (unreachable is expected) and that the fallback ran.

## Claude Code, secondary

Run `./build.sh` first (it fills the gitignored `references/` folders), then from your course folder:

```bash
claude --plugin-dir /path/to/assignment-helper
```

Or add the repo as a marketplace: `/plugin marketplace add /path/to/assignment-helper`, then `/plugin install hwhelper@hwhelper-local`. Skills appear as `/hwhelper:hwhelper-dq` etc. Rubrics are looked up in `<course>/rubrics/`; output is also saved to `<week>/hwhelper/`.

## Optional extras

- **Humanizer site + AI-detector target (<20%):** used only when a browser tool is available (Claude Code / Claude in Chrome). It sends the draft body to a third-party site, and its detector availability is not verified. Follow your school's AI policy.
- **YouTube transcripts:** if the prompt links a YouTube video and you give no transcript, the skill tries to fetch it. In claude.ai the sandbox often can't reach YouTube; paste the transcript if it says so.
- **Textbook:** the skills do not download textbooks. Put your textbook in the course folder (Claude Code) or Project knowledge (chat); a library or publisher copy works.
