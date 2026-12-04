# 01 · Introduction and AI services in the cloud

**Owner:** Ali Ganji · **Slides:** 1–4 · **Time:** about 3:15 (plus 0:45 for the conclusion on slide 13)

## Key points

### How AI is delivered (slide 3)
- AWS presents its AI offer as layers. From bottom to top: infrastructure (GPU instances,
  Trainium, Inferentia); tools to build your own models (SageMaker AI); foundation models through
  one API (Bedrock); ready-made applications (Amazon Q).
- **Bedrock**: a managed service that gives API access to foundation models from Amazon and
  third parties (e.g. Anthropic, Meta, Mistral). It adds Guardrails (content and sensitive-data
  filters) and Knowledge Bases (retrieval-augmented generation over company documents).
- **SageMaker AI**: build, train, tune and deploy custom ML models. More control, more responsibility.
- **Trainium / Inferentia**: AWS-designed chips for training and inference, positioned as cheaper
  and more energy-efficient alternatives to general-purpose GPUs.
- Trade-off: the higher the layer, the less you manage and the less you control. This sets up
  Issa's shared responsibility slide.

### Impact on infrastructure (slide 4)
- IEA (2025): data centres used about **415 TWh in 2024 (about 1.5% of global electricity)**. The
  Base Case is about **945 TWh by 2030**, about 15% growth per year. Accelerated servers account
  for almost half of the net increase.
  - Note: a later IEA update ("Key questions on energy and AI") revises 2025 to 485 TWh and
    2030 to about 950 TWh. If asked, the picture is the same: roughly doubling by 2030.
- GPU scarcity: AWS offers **EC2 Capacity Blocks for ML** (reserve GPU capacity for a set period).
- Cost: inference is billed per token or per hour, so costs grow with usage. This needs tagging,
  budgets and right-sizing, which links to the module topic "tagging cloud resources".
- Security: new assets (model weights, training data, prompts, logs). Same controls as our D4
  storage: KMS encryption, blocked public access, least-privilege access.

## Links to our Part 1 build
- D4: an S3 bucket with SSE-KMS and a TLS-only policy is exactly how you would store training
  data or Bedrock knowledge-base documents.
- D2: least-privilege IAM. Model access should be `bedrock:InvokeModel` on specific model ARNs,
  not `bedrock:*`.

## Q&A prep
- *Why not just run your own GPUs?* Capital cost, scarcity, utilisation. The cloud lets you rent
  for a training run and stop paying afterwards.
- *Is Bedrock safe for client data?* AWS states prompts and completions aren't used to train AWS
  models or shared with model providers (AWS 2025i). The customer still controls IAM, encryption
  and what data is sent.

## Sources
AWS 2023; AWS 2025a, b, c, i; IEA 2025. Full entries are in `references.md`.
