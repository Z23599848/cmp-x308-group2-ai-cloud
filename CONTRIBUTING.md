# Contributing guide

The module leader marks "contribution of every member". The final slide lists who did what, and
anyone who did nothing is written down as **None**. This repo is our evidence, so please push
your work from **your own GitHub account**.

## Ground rules

1. **Own your section.** Edit the slides that have your name in the footer, plus your file in
   `research/`. If you want to change someone else's slide, comment on their pull request or open
   an issue.
2. **Write your own words.** Speaker notes are what you will say, so write them the way you speak.
   Don't paste text from websites or AI tools into the notes.
3. **Reference everything.** Every claim, number and image needs a source in `references.md`,
   in Harvard style with an access date.
4. **Small pull requests, early.** It's better to push a rough version on Friday than a perfect
   one on Sunday night.
5. **Never commit secrets.** No AWS keys, passwords or personal data, ever.

## Workflow in the browser (no installation needed)

1. Accept the collaborator invite that Ali sends you.
2. Open **Issues**, find the one with your name, and assign it to yourself.
3. Open `slides/deck.md` and click the pencil icon. Edit your slides and the comment block under
   each one (your speaker notes).
4. Scroll down, choose **Create a new branch for this commit**, name it `yourname/topic`, and
   click **Propose changes**.
5. Open the pull request and write `Closes #<issue number>` in the description.
6. Wait for the green tick from the build. Then download the `group2-slides` artifact from the
   Actions run and check how your slides look.
7. Ali reviews and merges.

## Workflow on your laptop

```bash
git clone <repo url>
cd cmp-x308-group2-ai-cloud
npm install
git switch -c yourname/topic
# edit slides/deck.md and research/<your file>.md
npm run preview            # check it at http://localhost:8080
git add -A && git commit -m "feat: add speaker notes for AI security slides"
git push -u origin yourname/topic
```

Then open the pull request on GitHub.

## Commit messages

Use `type: description`, where the type is `feat` (new content), `fix` (a correction), `docs`
(planning or notes) or `chore`.

Example: `feat: add GuardDuty attack sequence example to slide 5`

## Slide rules

- At most about 6 bullets per slide. Slides support what you say; they don't replace it.
- Use the existing building blocks (`card`, `flow`, `stat`, `takeaway`), so the deck looks consistent.
- Colours have meanings: green for a benefit or control, red for a threat, amber for a caution.
- Keep the `src` line at the bottom of each slide up to date.
