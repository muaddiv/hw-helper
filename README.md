# hwhelper

Four Claude skills that turn an assignment prompt into a submission-ready draft, with no back-and-forth:

| Skill | Produces |
|---|---|
| `hwhelper-dq` | Initial discussion post, about 200 words, APA 7 |
| `hwhelper-peer-response` | One reply to a classmate's post (pasted in) |
| `hwhelper-paper` | APA 7 `.docx` plus a PDF check copy |
| `hwhelper-ppt` | Editable `.pptx` with speaker-notes script on every slide |

`shared/rules.md` is the single rule set; `shared/workflow.md` is the common pipeline. `build.sh` combines them with each type-specific `src/<skill>/SKILL.md` to generate every uploadable file (see Maintaining).

## Install (same content in every format, kept in sync)

Everything uploadable is committed, so there is nothing to build before using it.

| Option | Files | Notes |
|---|---|---|
| **All four at once (easiest)** | `upload/hwhelper-plugin.zip` | One upload, as a plugin |
| Single file | `upload/<skill>/SKILL.md` | Rules and workflow inlined (about 175 lines each) |
| Zip | `upload/<skill>.zip` | Skill folder with `SKILL.md` and `references/`; upload as-is |

## Claude chat (claude.ai), primary

1. Open **Customize → Plugins → Add → Upload plugin** and select the repo download: on GitHub choose **Code → Download ZIP** (no git needed) and upload that file as it is. That installs all four skills at once. `upload/hwhelper-plugin.zip` is the same plugin as a single file. Use either the plugin or the individual skills, not both, or you'll have duplicates.
   - One skill at a time instead: Settings → Capabilities → Skills → download a zip from the `upload/` folder on GitHub (it is not part of Download ZIP) and upload it (or a `SKILL.md` file; zip it yourself if the uploader insists on a zip).
2. Create a Project for the course. Add the textbook, the DQ rubric, each paper/presentation rubric, the essay writing guide and the syllabus to Project knowledge.
3. In a chat inside that Project, type e.g. `hwhelper-dq: list out advantages of using SWOT analysis`. Other forms: `hwhelper-peer-response: <classmate's post>`, `hwhelper-paper: <instructions>`, `hwhelper-ppt: <instructions>`.

The skill asks at most one batched question, and only for something required (missing prompt or rubric, or personal input the prompt demands). To include your own example up front: `hwhelper-dq: <prompt>. My example: <one line>`.

The `remove-ai-marks` HTTP service is usually unreachable from the chat sandbox; the skill says so and runs a local invisible-character/metadata fallback, then the humanizer.

## Maintaining (not needed for users)

Edit only `src/<skill>/SKILL.md` (the type-specific part) and `shared/*.md`, then run `./build.sh`. It regenerates `skills/` (the Claude Code plugin), `upload/*/SKILL.md` and `upload/*.zip` (including the plugin zip) from the same sources, so all four skills and both formats share identical rules. `./build.sh --check` fails if any committed output is stale; CI runs it on every push. After merging or accepting suggested edits to `src/` or `shared/`, run `./build.sh` and commit the regenerated files with them; never edit `skills/` or `upload/` by hand.

### Manual checks to run in claude.ai (not testable from here)

- [ ] `hwhelper-plugin.zip` uploads without error and all four skills show as enabled.
- [ ] The Project holds textbook and rubrics; run one `hwhelper-dq: ...` and confirm it finds the rubric without an upload.
- [ ] Output is ~200 words, APA correct, sources open, no invented personal details.
- [ ] `hwhelper-paper` returns `.docx` + PDF; `hwhelper-ppt` returns a `.pptx` that opens in PowerPoint and Google Slides with notes on every slide.
- [ ] Final answer states the remove-ai-marks status (unreachable is expected) and that the fallback ran.

## Claude Code, secondary

From your course folder (no build step):

```bash
claude --plugin-dir /path/to/assignment-helper
```

Or, from a git clone (Download ZIP leaves out the marketplace file), add the repo as a marketplace: `/plugin marketplace add /path/to/assignment-helper`, then `/plugin install hwhelper@hwhelper-local`. Skills appear as `/hwhelper:hwhelper-dq` etc. Rubrics are looked up in `<course>/rubrics/`; output is also saved to `<week>/hwhelper/`.

## Optional extras

- **Clever AI Humanizer + AI-detector target (<20%):** off by default. It runs only if you explicitly authorize sending the draft body (never the references) to cleverhumanizer.ai, and only when a browser tool is available (Claude Code / Claude in Chrome). If the site has a detector, the skill re-humanizes up to 3 rounds until the score is under 20% and reports the score it actually read. Detector availability is not verified. Otherwise the skill just says the step wasn't run. Follow your school's AI policy.
- **YouTube transcripts:** if the prompt links a YouTube video and you give no transcript, the skill tries to fetch it. In claude.ai the sandbox often can't reach YouTube; paste the transcript if it says so.
- **Textbook:** the skills do not download textbooks. Put your textbook in the course folder (Claude Code) or Project knowledge (chat); a library or publisher copy works.
