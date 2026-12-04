# 03 · AI for cloud operations and AI-generated IaC

**Owner:** Ahmed Layan · **Slides:** 7, 8 · **Time:** about 3:00

> Starter notes from Ali. Please check each source, add your own example, and write the speaker
> notes in `slides/deck.md` in your own words.

## Starting points

### Slide 7: AIOps and predictive scaling
- Our D3 build used **target tracking** (reactive): scale out when average CPU passes 50%.
  Instances arrive after the load starts; scale-in took about 15 minutes.
- **Predictive scaling** (AWS 2025g): uses ML on historical CloudWatch data to forecast daily and
  weekly patterns, and launches capacity before demand arrives. It needs at least 24 hours of
  history. AWS recommends using it together with dynamic scaling.
- **CloudWatch anomaly detection** (AWS 2025h): trains a model on a metric's history and creates
  an expected band. Alarms fire when the metric leaves the band, so there are fewer static
  thresholds to tune.
- Critical angle: forecasts depend on history; one-off events (a product launch) still need
  reactive policies.

### Slide 8: AI-generated Terraform
- AI coding assistants can generate a VPC, security groups or IAM policies in seconds. Useful,
  but they reproduce insecure patterns they have seen.
- **Spracklen et al. (2025)**, USENIX Security: tested 16 code LLMs on 576,000 code samples.
  Hallucinated (non-existent) packages averaged at least 5.2% for commercial models and 21.7% for
  open-source models. Attackers can register those names ("slopsquatting"), which makes it a
  supply-chain risk. *Please open the paper and confirm these two figures before presenting.*
- **Perry et al. (2023)**, ACM CCS: participants with an AI assistant wrote less secure code and
  were more likely to believe their code was secure.
- Guardrail pipeline: AI draft → `terraform fmt` / `validate` → Checkov or Trivy scan →
  `terraform plan` reviewed in a PR → CI applies with a least-privilege role.

## Ideas to make it yours
- Show one bad generated snippet (e.g. SSH open to `0.0.0.0/0`) next to the fixed version from
  our D2 build.
- Mention that our module brief forbids exactly those patterns.

## Q&A prep
- *Would you use AI for your Part 1 Terraform?* Only as a draft. Validate, scan, review, and
  declare the use honestly.
- *What is slopsquatting?* Registering package names that AI tools tend to invent, so that
  anyone copying the generated code installs malware.

## Sources
AWS 2025g, h; Spracklen et al. 2025; Perry et al. 2023; Checkov 2025; HashiCorp 2025.
