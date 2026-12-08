# 01 · Introduction and AI services in the cloud

**Owner:** Ali Ganji (`Z23599848`) · **Slides:** 1–4, 13 · **Time:** ~3:45 total (3:00 intro/services + 0:45 conclusion)

## Key points

### How AI is delivered (Slide 3)
- AWS delivers AI across four layers:
  1. **Applications:** **Amazon Q Business** `(AWS, 2025n)` — enterprise generative AI assistant grounded in company data with native access controls.
  2. **Foundation models:** **Amazon Bedrock** `(AWS, 2025k)` — serverless API to multi-provider models (Amazon, Anthropic, Meta, Mistral), plus **Bedrock Guardrails** (harmful content, PII redaction, prompt-injection filtering) and **Knowledge Bases** (managed RAG).
  3. **Build your own:** **Amazon SageMaker AI** & **Amazon EKS** `(AWS, 2025e)` — custom model training/tuning and containerised GPU orchestration (HyperPod + EKS links directly to **Week 10 Kubernetes** and **Week 1 Docker** hardening).
  4. **Infrastructure:** GPU instances plus **AWS Trainium** (training) and **AWS Inferentia** (inference) custom chips `(AWS, 2025b)`.
- **Control trade-off:** higher layers reduce operational management, while customer control narrows.

### Impact on infrastructure (Slide 4)
- **IEA (2025) *Energy and AI*** `(IEA, 2025)`: global data-centre electricity demand was **~415 TWh in 2024** (~1.5% of global electricity), projected in the Base Case to reach **~945 TWh by 2030** (~3% of global demand, ~15% annual growth). Accelerated AI servers drive **almost half** of the net increase (~30%/yr growth).
- **Capacity:** scarce GPUs push teams toward **EC2 Capacity Blocks for ML** `(AWS, 2023)` and custom silicon `(AWS, 2025b)`.
- **FinOps & tagging:** per-token Bedrock inference scales with every request, requiring **AWS Cost Allocation Tags** `(AWS, 2025g)` and team budgets.
- **New assets & D4 security:** model weights, training data, prompts, and logs must be inventoried, encrypted with **S3 SSE-KMS** `(AWS, 2025i)`, restricted with TLS-only bucket policies (`aws:SecureTransport`), and governed by least-privilege IAM (`bedrock:InvokeModel` on named ARNs).

## Module & Part 1 links
- **D4 Storage:** S3 Block Public Access + SSE-KMS + TLS-only policy directly protects training data and RAG buckets.
- **D2 IAM:** Scope `bedrock:InvokeModel` to named model ARNs rather than `bedrock:*`.
- **Weeks 1 & 10:** Custom model containers on SageMaker/EKS apply digest-pinned non-root images and Trivy/Inspector scanning.

## Sources
Harvard references `AWS (2023)`, `AWS (2025b)`, `AWS (2025e)`, `AWS (2025g)`, `AWS (2025i)`, `AWS (2025k)`, `AWS (2025n)`, and `IEA (2025)` in `references.md`.
