# 04 · New threats, shared responsibility and governance

**Owner:** Issa Amtot (`A00015038`) · **Slides:** 9–11 · **Time:** ~3:30

## Key points

### Slide 9: New threats (with AI & on AI)
- **NCSC (2024)**: assesses AI will **almost certainly** (90–99%) increase cyber-attack volume and impact via improved social engineering, deepfake voice targeting admins, and faster reconnaissance.
- **CSA Top Threats to Cloud Computing (2024)** `(CSA, 2024)`: misconfiguration, weak IAM, and insecure APIs remain top cloud exposures—amplified by AI speed.
- **OWASP Top 10 for LLM Applications 2025** `(OWASP, 2024)` & **MITRE ATLAS** `(MITRE, 2025)`:
  - `LLM01` Prompt injection (direct and indirect)
  - `LLM02` Sensitive information disclosure (e.g., **Samsung 2023** source-code leak into ChatGPT `(Gurman, 2023)`)
  - `LLM04` Data and model poisoning
  - `LLM06` Excessive agency (mirrors **Lab 4** least privilege)
  - `LLM10` Unbounded consumption ("denial of wallet")

### Slide 10: Shared responsibility & Zero Trust for AI
- **AWS Generative AI Security Scoping Matrix** `(AWS, 2024)`: Scopes 1 (Consumer apps) → 2 (Enterprise SaaS) → 3 (Pre-trained APIs / Bedrock) → 4 (Fine-tuned models) → 5 (Self-trained / SageMaker AI). Customer ownership expands across data, model weights, and training pipelines.
- **Bedrock data protection** `(AWS, 2024)`: AWS confirms prompts and completions are not used to train AWS models or shared with third-party providers.
- **NIST SP 800-207 Zero Trust Architecture** `(Rose et al., 2020)` (Week 5 module resource): never trust an AI agent implicitly; enforce per-request IAM, private VPC endpoints, CloudTrail logging, and output guardrails.

### Slide 11: Governance, ethics & sustainability
- **UK GDPR / ICO** `(ICO, 2023)`: lawful basis, data minimisation, mandatory DPIA, explainability, and Article 22 human review.
- **EU AI Act (Reg. (EU) 2024/1689)** `(European Union, 2024)` & **2026 Digital Omnibus** `(Pinsent Masons, 2026)`: prohibitions (Feb 2025) and GPAI rules (Aug 2025) are active; high-risk obligations shifted to **2 Dec 2027** (Annex III) and **2 Aug 2028** (Annex I).
- **ISO/IEC 27017:2015** `(ISO, 2015)`: clarifies shared cloud security responsibilities for global firms.
- **Scenario ethics & sustainability:** *"Trusted digital identities for new starters"* require bias testing and human oversight; **IEA (2025)** projects data-centre power roughly doubling by 2030, motivating **Trainium / Inferentia** `(AWS, 2025b)`, right-sized models, low-carbon regions, and AWS carbon tracking.

## Sources
Harvard references `AWS (2024)`, `AWS (2025b)`, `AWS (2025e)`, `CSA (2024)`, `European Union (2024)`, `Gurman (2023)`, `ICO (2023)`, `IEA (2025)`, `ISO (2015)`, `MITRE (2025)`, `NCSC (2024)`, `OWASP (2024)`, `Pinsent Masons (2026)`, and `Rose et al. (2020)` in `references.md`.
