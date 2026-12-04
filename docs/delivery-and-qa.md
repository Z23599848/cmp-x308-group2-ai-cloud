# Delivery checklist and Q&A prep

Delivery is worth **7 of the 20 marks**, more than any other criterion.

## Timing plan (15:00 hard limit)

| Clock | Slide | Speaker | Handover line |
|---|---|---|---|
| 0:00 | 1–4 | Ali | "Now Omar will show how AI is already used to protect the cloud." |
| 4:00 | 5–6 | Omar | "Ahmed will now look at AI on the operations side." |
| 7:00 | 7–8 | Ahmed | "Issa will now cover the new risks this creates." |
| 10:00 | 9–11 | Issa | "Omar will bring this together into recommendations." |
| 13:30 | 12 | Omar | "Ali will close." |
| 14:15 | 13 | Ali | "Thank you, we're happy to take questions." |

If we're running over at the 10:00 mark, Issa shortens slide 11 to its two headline points.

## Rehearsal checklist

- [ ] Full timed run on Sunday, finishing under 14:30
- [ ] Every handover line said out loud at least once
- [ ] Nobody reads from the slides; notes are prompts only
- [ ] Each member can explain every source on their own slides
- [ ] PDF opens on a different laptop, fonts look right
- [ ] Backup copy on a USB stick and in email, in case the room PC fails
- [ ] Arrive at DB117 by 13:50 on Tuesday

## Likely questions, and who answers

| Question | Answers | Short answer to build on |
|---|---|---|
| Is AI security just normal cloud security? | Issa | Mostly yes: IAM, encryption and logging still apply. New parts are prompt injection, model poisoning and the scope-based responsibility split. |
| How does GuardDuty use ML, and what can it miss? | Omar | Baselines normal behaviour and correlates signals into attack sequences. It can miss low-and-slow attacks and anything from sources that aren't enabled. |
| Why not let AI respond automatically to everything? | Omar | False positives could cause outages; keep human approval for destructive actions. |
| Predictive scaling vs target tracking: which did you use in D3? | Ahmed | We used target tracking at 50% CPU. Predictive suits regular patterns and needs at least 24 hours of history; best used together. |
| Would you use AI to write the Terraform for this module? | Ahmed | Only as a draft, then validate, scan with Checkov or Trivy, and review the plan. The brief's rules (no `0.0.0.0/0` SSH, no wildcards) are what we check against. |
| Who is responsible if a Bedrock app leaks data? | Issa | The customer controls what data is sent, IAM and guardrails. AWS secures the service and states prompts aren't used to train its models. |
| Does the EU AI Act apply to a UK company? | Issa | Yes, if it places AI systems on the EU market or their output is used in the EU. UK GDPR applies regardless. |
| Is the energy cost of AI worth it? | Ali | Depends on use. Efficient chips, right-sized models and low-carbon regions reduce it; the IEA projects demand roughly doubling by 2030. |
| Which recommendation would you do first? | Omar | Enable GuardDuty, Security Hub and CloudTrail, and least-privilege model access. It's cheap and covers all teams. |

## If we get a question nobody prepared for

Ali passes it to the most relevant member. The member answers briefly and honestly. If unsure,
say what we know, then: "We didn't research that specifically, but we'd expect ... because ...".
