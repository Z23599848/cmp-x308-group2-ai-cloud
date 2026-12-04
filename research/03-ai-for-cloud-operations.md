# 03 · AI for cloud operations and AI-generated IaC

**Owner:** Ahmed Layan (`A00035389`) · **Slides:** 7, 8 · **Time:** ~3:00

## Key points

### Slide 7: AIOps and predictive scaling
- **Lab 9 / D3 baseline (reactive):** Target tracking scales out after average CPU passes 50%; instances launch *after* demand spikes, and scale-in took ~15 minutes.
- **EC2 Auto Scaling Predictive Scaling** `[14]`: trains on up to 14 days of CloudWatch history (needs ≥24 hours) to forecast **48 hours ahead** (refreshed every 6 hours) and scale out before recurring peaks. Because forecast mode does not scale in, AWS recommends combining it with dynamic target tracking.
- **CloudWatch Anomaly Detection** `[15]`: builds dynamic `ANOMALY_DETECTION_BAND` baselines from up to 2 weeks of history, cutting static threshold tuning and false alarms.
- **Container & AIOps link:** **Kubernetes HorizontalPodAutoscaler (`autoscaling/v2`)** `[16]` scales container pods (Week 10), while AI log/metric/trace correlation accelerates root-cause analysis.

### Slide 8: AI-generated Terraform & IaC guardrails
- **Insecure defaults:** LLMs frequently generate `0.0.0.0/0` SSH, `"Action": "*"`, and public S3 buckets—all forbidden by our Part 1 brief.
- **Spracklen et al. (2025), USENIX Security** `[17]`: evaluated 16 code LLMs across 576,000 samples; hallucinated non-existent packages averaged **≥5.2%** (commercial) and **21.7%** (open-source), enabling **slopsquatting** supply-chain attacks.
- **Perry et al. (2023), ACM CCS** `[18]`: users with AI assistants wrote less secure code while feeling more confident it was secure.
- **4-stage guardrail pipeline (Lab 7):** AI draft (with security constraints) → `terraform fmt` & `validate` `[20]` → **Checkov / Trivy** policy scan `[19]` → human PR review of `terraform plan` applied by least-privilege CI `[20]`.

## Sources
IEEE `[14]`–`[20]` in `references.md`.
