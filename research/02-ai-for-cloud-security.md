# 02 · AI for cloud security & six-team recommendations

**Owner:** Omar Fardin Aziz (`A00025727`) · **Slides:** 5, 6, 12 · **Time:** ~3:45 total (2:45 security + 1:00 recommendations)

## Key points

### Slide 5: ML inside AWS security services
- **Amazon GuardDuty** `(AWS, 2025d)`: agentless detection baselining CloudTrail management events, VPC Flow Logs, and DNS logs.
- **GuardDuty Extended Threat Detection** `(AWS, 2025d)`: correlates weak signals across resources over a **24-hour rolling window** into a single **Critical** attack-sequence finding mapped to MITRE ATT&CK with remediation guidance. Requires **S3 Protection** enabled for S3 data attack sequences.
- **Amazon Macie** `(AWS, 2025m)`: ML + pattern matching for PII/credentials in S3 (practised in **Lab 3**).
- **Amazon Inspector** `(AWS, 2025l)`: continuous CVE scanning across EC2, Lambda, and **ECR container images** (links **Week 1** hardening and **Week 10** Docker/Kubernetes workloads).
- **AWS Security Hub CSPM** `(AWS, 2025j)`: aggregates findings and benchmarks posture against **CIS, AWS FSBP, and NIST SP 800-53**.

### Slide 6: Event-driven automated response (SOAR)
- **Pipeline:** GuardDuty `(AWS, 2025d)` → Security Hub `(AWS, 2025j)` → **Amazon EventBridge** rule → **AWS Lambda / SSM Automation** `(AWS, 2025a)` (swap into quarantine SG mirroring **D2** per-team SGs; revoke IAM role sessions; snapshot EBS) → **Amazon SNS** alert + **human-in-the-loop gate** before destructive termination.
- **Critical trade-offs:** automated containment responds in seconds 24/7 `(AWS, 2025a, 2025c)`, but false positives risk production outages, attackers use low-and-slow evasion, and disabled log sources create blind spots.

### Slide 12: Six-team recommendations (Part 1 alignment)
- Maps `DevOpsTeam`, `RedTeam`, `ComplianceTeam`, `D-TransformationTeam`, `SalesTeam`, and `AdministrativeTeam` directly to their Part 1 D1–D4 subnets, security groups, and IAM permissions, anchored by a cross-cutting **Zero Trust** `(Rose et al., 2020)` baseline (GuardDuty `(AWS, 2025d)`, Security Hub `(AWS, 2025j)`, CloudTrail `(AWS, 2025o)`, and `bedrock:InvokeModel` on named ARNs `(AWS, 2024, 2025k)`).

## Sources
Harvard references `AWS (2024)`, `AWS (2025a)`, `AWS (2025c)`, `AWS (2025d)`, `AWS (2025g)`, `AWS (2025i)`, `AWS (2025j)`, `AWS (2025k)`, `AWS (2025l)`, `AWS (2025m)`, `AWS (2025o)`, and `Rose et al. (2020)` in `references.md`.
