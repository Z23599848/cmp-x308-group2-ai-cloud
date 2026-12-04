# Group 2: The Impact of AI on Cloud Computing

**CMP020X308A Secure Cloud Computing — Coursework Portfolio 2, Part 2 (Group Presentation, 20 marks)**  
University of Roehampton, Autumn 2026 · Module Tutor: Dr Hadis Rezaei  
Live Presentation: **Tuesday 8 December 2026, 14:00 · Room DB117** · Moodle PDF Deadline: **Monday 7 December 2026, 12:00 AM**

Private repository for Group 2 (`https://github.com/Z23599848/cmp-x308-group2-ai-cloud`). All slides, speaker scripts, research notes, Q&A preparation, and PDF build outputs live here.

## Group 2 Roster & Presenting Split (~14:00 scripted, 15:00 limit)

| Member | Student ID | Slides | Section | Scripted Time |
|---|---|---|---|---|
| **Ali Ganji** (group lead) | `Z23599848` | 1–4, 13 | Title, introduction, AI services & IEA infrastructure, conclusion | ~3:45 |
| **Omar Fardin Aziz** | `A00025727` | 5, 6, 12 | AI for cloud security, automated SOAR response, six-team recommendations | ~3:45 |
| **Ahmed Layan** | `A00035389` | 7, 8 | AIOps predictive scaling, AI-generated Terraform & guardrails | ~3:00 |
| **Issa Amtot** | `A00015038` | 9, 10, 11 | New threats, shared responsibility & Zero Trust, governance/sustainability | ~3:30 |

Slides **14** (IEEE References `[1]`–`[32]`) and **15** (Contributions & AI Use Declaration) are displayed rather than presented verbally.

## Repository Layout

```text
slides/deck.md                                                        Marp presentation (15 slides + timed speaker scripts)
slides/themes/signal.css                                              Custom 16:9 Swiss/editorial slide theme + SVG/table styling
dist/AliGanji_OmarAziz_AhmedLayan_IssaAmtot_Portfolio2_Presentation.pdf  Ready-to-upload Moodle PDF
references.md                                                         Verified IEEE master bibliography ([1]–[32])
research/                                                             Section deep-dives (01–04)
docs/brief-summary.md                                                 Marking rubric & module alignment summary
docs/team-plan.md                                                     Roles, deadlines & collaboration workflow
docs/delivery-and-qa.md                                               Timed handover script & 16-question Examiner Q&A Playbook
docs/ai-use-declaration.md                                            Running AI assistance declaration
docs/kickoff-message.md                                               Group kickoff email template
scripts/build.sh                                                      Local & CI Marp build script (PDF + PPTX)
```

## Build Locally

```bash
npm ci
npm run build        # outputs PDF and rehearsal PPTX into dist/
npm run preview      # live slide server at http://localhost:8080
```

## Marking Scheme (20 Marks)

| Criterion | Marks |
|---|---|
| Content, research depth, real cloud examples | 6 |
| Critical analysis of benefits, risks and security implications | 4 |
| Structure, slide design, referencing | 3 |
| Delivery, time management, every member's contribution, Q&A response | 7 |
