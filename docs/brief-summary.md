# Brief summary: Portfolio 2, Part 2 (group presentation)

This summary aligns our plan with the official Moodle brief (**Assessment Details for Portfolio 2**, `Coursework_Portfolio_2.pdf`) and Moodle announcements from Dr Hadis Rezaei.

## The task

- **Topic:** The impact of Artificial Intelligence (AI) on cloud computing.
- **Format:** a 15-minute live presentation in the Week 11 session (**Tuesday 8 December 2026, DB117**), followed by questions from the module team. Strictly 15 minutes; you may be stopped if you run over.
- **Every member must present part of it.**
- **Slide count:** 10–15 slides (our deck uses **15 slides**: 13 presented + References + Contributions). Use diagrams, short points, and visuals rather than paragraphs.
- **Referencing:** Every claim, statistic, and visual must be cited. *(Note: the Brief PDF mentions Harvard style; this repository currently applies **IEEE numbered citations** `[1]`–`[32]` across all slides and `references.md` per group lead preference—double-check if Harvard is preferred before final upload.)*
- **Upload:** One member uploads the slides as a PDF before the session (`Coursework 2 - Presentation File - Submission`, due **Monday, 7 December 2026, 12:00 AM**).
  - Moodle submission box specifies `GroupMemberNames_Portfolio2_Presentation` → built as `dist/AliGanji_OmarAziz_AhmedLayan_IssaAmtot_Portfolio2_Presentation.pdf`.
- **Final slide:** Each member's name, Student ID, and responsibilities. Write **"None"** for any member who did not contribute (module leader's forum post, 24 Nov 2026).

## Themes covered (all 4 core themes + scenario link)

1. **AI services in the cloud** (Amazon Q, Bedrock + Guardrails/RAG, SageMaker AI + EKS/Kubernetes, GPU/Trainium/Inferentia, IEA energy & FinOps)
2. **AI for cloud security** (GuardDuty + Extended Threat Detection, Macie, Inspector container/AMI scanning, Security Hub, EventBridge + Lambda/SSM automated containment)
3. **AI for cloud operations** (Predictive Auto Scaling vs Lab 9 Target Tracking, CloudWatch Anomaly Detection, Kubernetes HPA, AI-generated Terraform risks & Checkov/Trivy/PR guardrails)
4. **New threats, shared responsibility, governance & sustainability** (NCSC 2024, CSA Top Threats 2024, OWASP LLM Top 10 2025, MITRE ATLAS, AWS GenAI Scoping Matrix, NIST SP 800-207 Zero Trust, UK GDPR/ICO, EU AI Act + 2026 Digital Omnibus, ISO/IEC 27017, IEA sustainability)
5. **Link to the scenario** (Recommendations for all six teams—`DevOpsTeam`, `RedTeam`, `ComplianceTeam`, `D-TransformationTeam`, `SalesTeam`, `AdministrativeTeam`—mapped to Part 1 D1–D4 network/IAM boundaries)

## Marks (20)

| Criterion | Marks | How Group 2 earns full marks |
|---|---|---|
| Content, research depth, real cloud examples | 6 | Named AWS services on every theme slide, real cases (Samsung 2023, GuardDuty attack sequences, Spracklen et al. slopsquatting), authoritative sources, direct links to Labs 1–10 |
| Critical analysis of benefits, risks, security | 4 | Every theme weighs both benefits **and** limits/risks (e.g., SOAR false positives + human gate, predictive vs reactive lag, slopsquatting/over-confidence, Zero Trust shift across Scopes 1–5) |
| Structure, slide design, referencing | 3 | Custom `signal` theme, 3 bespoke inline SVG diagrams/charts, consistent IEEE `[n]` inline tags + Slide 14 bibliography + full `references.md`, Slide 15 contributions + AI declaration |
| Delivery, timing, contribution, questions | 7 | Scripted to ~14:00 (safe margin under 15:00), crisp handovers, every member presents, 16-question Q&A Defence Playbook in `docs/delivery-and-qa.md` |
