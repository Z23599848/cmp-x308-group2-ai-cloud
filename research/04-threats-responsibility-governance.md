# 04 · New threats, shared responsibility and governance

**Owner:** Issa Amtot (`A00015038`) · **Slides:** 9–11 · **Time:** ~3:30

## Key points

### Slide 9: New threats (with AI & on AI)
- **NCSC (2024)** `[21]`: assesses AI will **almost certainly** (90–99%) increase cyber-attack volume and impact via improved social engineering, deepfake voice targeting admins, and faster reconnaissance.
- **CSA Top Threats to Cloud Computing (2024)** `[22]`: misconfiguration, weak IAM, and insecure APIs remain top cloud exposures—amplified by AI speed.
- **OWASP Top 10 for LLM Applications 2025** `[23]` & **MITRE ATLAS** `[25]`:
  - `LLM01` Prompt injection (direct and indirect)
  - `LLM02` Sensitive information disclosure (e.g., **Samsung 2023** source-code leak into ChatGPT `[24]`)
  - `LLM04` Data and model poisoning
  - `LLM06` Excessive agency (mirrors **Lab 4** least privilege)
  - `LLM10` Unbounded consumption ("denial of wallet")

### Slide 10: Shared responsibility & Zero Trust for AI
- **AWS Generative AI Security Scoping Matrix** `[26]`: Scopes 1 (Consumer apps) → 2 (Enterprise SaaS) → 3 (Pre-trained APIs / Bedrock) → 4 (Fine-tuned models) → 5 (Self-trained / SageMaker AI). Customer ownership expands across data, model weights, and training pipelines.
- **Bedrock data protection** `[26]`: AWS confirms prompts and completions are not used to train AWS models or shared with third-party providers.
- **NIST SP 800-207 Zero Trust Architecture** `[27]` (Week 5 module resource): never trust an AI agent implicitly; enforce per-request IAM, private VPC endpoints, CloudTrail logging, and output guardrails.

### Slide 11: Governance, ethics & sustainability
- **UK GDPR / ICO** `[29]`: lawful basis, data minimisation, mandatory DPIA, explainability, and Article 22 human review.
- **EU AI Act (Reg. (EU) 2024/1689)** `[30]` & **2026 Digital Omnibus** `[31]`: prohibitions (Feb 2025) and GPAI rules (Aug 2025) are active; high-risk obligations shifted to **2 Dec 2027** (Annex III) and **2 Aug 2028** (Annex I).
- **ISO/IEC 27017:2015** `[32]`: clarifies shared cloud security responsibilities for global firms.
- **Scenario ethics & sustainability:** *"Trusted digital identities for new starters"* require bias testing and human oversight; **IEA (2025)** `[5]` projects data-centre power roughly doubling by 2030, motivating **Trainium / Inferentia** `[4]`, right-sized models, low-carbon regions, and AWS carbon tracking.

## Sources
IEEE `[4]`, `[5]`, `[21]`–`[27]`, `[29]`–`[32]` in `references.md`.
