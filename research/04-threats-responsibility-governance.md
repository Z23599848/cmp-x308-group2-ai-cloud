# 04 · New threats, shared responsibility and governance

**Owner:** Issa Amtot · **Slides:** 9, 10, 11 · **Time:** about 3:30

> Starter notes from Ali. Please check each source, add your own example, and write the speaker
> notes in `slides/deck.md` in your own words.

## Starting points

### Slide 9: new threats
- **NCSC (2024)**: AI will almost certainly increase the volume and heighten the impact of cyber
  attacks over the next two years, mainly by improving existing tactics such as reconnaissance
  and social engineering.
- **OWASP Top 10 for LLM Applications 2025**:
  - LLM01 Prompt injection. Direct ("ignore previous instructions") or indirect (hidden text in
    a document or web page that the model reads).
  - LLM02 Sensitive information disclosure.
  - LLM04 Data and model poisoning.
  - LLM06 Excessive agency (an agent with too many permissions; same idea as least privilege).
  - LLM10 Unbounded consumption (cost blow-up, "denial of wallet").
- **Real case:** Samsung restricted staff use of generative AI after engineers pasted internal
  source code into ChatGPT (Gurman, 2023).
- **MITRE ATLAS**: an ATT&CK-style knowledge base of attacks on AI systems.

### Slide 10: shared responsibility for AI
- **AWS Generative AI Security Scoping Matrix** (AWS 2024): five scopes. 1 Consumer app,
  2 Enterprise app, 3 Pre-trained models, 4 Fine-tuned models, 5 Self-trained models. Moving from
  scope 1 to 5, the customer owns more (data, model, training pipeline).
- Always the customer's job: data classification, IAM, logging, guardrails, checking outputs.
- Bedrock: AWS states prompts and completions are not used to train AWS models and are not
  shared with third parties (AWS 2025i).

### Slide 11: governance, ethics, sustainability
- **UK GDPR / ICO guidance**: lawful basis, data minimisation, DPIA for high-risk processing,
  explainability, Article 22 rights on solely automated decisions.
- **EU AI Act (Regulation (EU) 2024/1689)**: risk-based. Prohibitions since 2 Feb 2025;
  general-purpose AI obligations since 2 Aug 2025. Under the **2026 Digital Omnibus on AI**,
  standalone high-risk obligations moved to **2 Dec 2027**, and high-risk AI in regulated
  products to **2 Aug 2028** (Pinsent Masons, 2026). *Check the final dates before presenting.*
- Scenario link: "trusted digital identities for new starters" may involve biometric or identity
  checks, which is a fairness and transparency risk.
- Sustainability: IEA projects data-centre demand roughly doubling by 2030; efficient chips,
  right-sized models, lower-carbon regions; the AWS Customer Carbon Footprint Tool.

## Q&A prep
- *Does the EU AI Act apply to a UK company?* Yes, if it places AI systems on the EU market or
  their output is used in the EU.
- *Is prompt injection solvable?* It can't be fully prevented today; reduce the impact with least
  privilege, input and output filtering (e.g. Bedrock Guardrails) and human approval.

## Sources
NCSC 2024; OWASP 2024; Gurman 2023; MITRE 2025; AWS 2024; AWS 2025i; AWS n.d.; ICO 2023;
European Union 2024; Pinsent Masons 2026; IEA 2025.
