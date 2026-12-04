# Group 2: The Impact of AI on Cloud Computing

CMP020X308A Secure Cloud Computing, Coursework Portfolio 2, **Part 2 (group presentation, 20 marks)**.
University of Roehampton, Autumn 2026. Module tutor: Dr Hadis Rezaei.

This is a private repo for our group. All of our slides, research and planning are in it, so the
commit history shows who contributed what.

## Key dates

| When | What | Owner |
|---|---|---|
| **Sat 5 Dec, 18:00** | Your section's slides, speaker notes and sources merged into `main` | Everyone |
| **Sun 6 Dec, 14:00** | Online run-through (full 15 minutes, timed) | Everyone |
| **Sun 6 Dec, 22:00** | Final PDF uploaded to Moodle ("Coursework 2 - Presentation File - Submission"). Moodle closes **Mon 7 Dec 00:00** | Ali |
| **Tue 8 Dec, 14:00** | Live presentation in the Week 11 session, DB117. 15 minutes plus questions | Everyone |

Every member has to present. If you are absent without approved mitigating circumstances, you get
no presentation marks.

## Who presents what (about 15 minutes in total)

| Member | Slides | Section | Time |
|---|---|---|---|
| **Ali Ganji** (group lead) | 1–4, 13 | Title, introduction, AI services in the cloud, conclusion | ~4:00 |
| **Omar Fardin Aziz** | 5, 6, 12 | AI for cloud security, automated response, recommendations | ~4:00 |
| **Ahmed Layan** | 7, 8 | AIOps and predictive scaling, AI-generated Terraform | ~3:00 |
| **Issa Amtot** | 9, 10, 11 | New threats, shared responsibility for AI, governance | ~3:30 |

The References (14) and Contributions (15) slides are shown but not presented.

## Repo layout

```
slides/deck.md              the presentation (Marp markdown). Speaker notes are in HTML comments
slides/themes/signal.css    slide design
research/                   one research file per section, with sources and Q&A prep
references.md               master reference list (Harvard), with access dates
docs/team-plan.md           roles, how we work, timeline, decisions
docs/brief-summary.md       what the marking scheme asks for
docs/delivery-and-qa.md     rehearsal checklist and likely questions
docs/ai-use-declaration.md  honest record of any AI tool use (required by the brief)
dist/                       latest built PDF (view this if you don't want to build)
```

## How to contribute (short version)

1. Pick up your issue on the **Issues** tab. Each one has a checklist.
2. Make a branch named after you, e.g. `omar/ai-security`.
3. Edit **your** slides in `slides/deck.md` and **your** file in `research/`. Write the speaker
   notes in your own words.
4. Open a pull request. Ali reviews it and merges. GitHub Actions builds the PDF so you can check it.

You can do all of this in the browser. Open the file on GitHub, click the pencil icon, and choose
"Create a new branch" when you commit. The full guide is in [CONTRIBUTING.md](CONTRIBUTING.md).

## Build the slides locally (optional)

```bash
npm install
npm run build        # writes dist/Group2_Portfolio2_Presentation.pdf and .pptx
npm run preview      # live preview at http://localhost:8080
```

## Marking scheme (20 marks)

| Criterion | Marks |
|---|---|
| Content, research depth, real cloud examples | 6 |
| Critical analysis of benefits, risks and security implications | 4 |
| Structure, slide design, referencing | 3 |
| Delivery, time management, every member's contribution, answering questions | 7 |

**If the build hangs on macOS:** Marp is launching your everyday Chrome. Point it at a separate
headless browser instead, e.g. `export CHROME_PATH=/path/to/chrome-headless-shell`, then build again.
