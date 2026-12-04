# 02 · AI for cloud security & six-team recommendations

**Owner:** Omar Fardin Aziz (`A00025727`) · **Slides:** 5, 6, 12 · **Time:** ~3:45 total (2:45 security + 1:00 recommendations)

## Key points

### Slide 5: ML inside AWS security services
- **Amazon GuardDuty** `[9]`: agentless detection baselining CloudTrail management events, VPC Flow Logs, and DNS logs.
- **GuardDuty Extended Threat Detection** `[9]`: correlates weak signals across resources over a **24-hour rolling window** into a single **Critical** attack-sequence finding mapped to MITRE ATT&CK with remediation guidance. Requires **S3 Protection** enabled for S3 data attack sequences.
- **Amazon Macie** `[10]`: ML + pattern matching for PII/credentials in S3 (practised in **Lab 3**).
- **Amazon Inspector** `[11]`: continuous CVE scanning across EC2, Lambda, and **ECR container images** (links **Week 1** hardening and **Week 10** Docker/Kubernetes workloads).
- **AWS Security Hub CSPM** `[12]`: aggregates findings and benchmarks posture against **CIS, AWS FSBP, and NIST SP 800-53**.

### Slide 6: Event-driven automated response (SOAR)
- **Pipeline:** GuardDuty `[9]` → Security Hub `[12]` → **Amazon EventBridge** rule → **AWS Lambda / SSM Automation** `[13]` (swap into quarantine SG mirroring **D2** per-team SGs; revoke IAM role sessions; snapshot EBS) → **Amazon SNS** alert + **human-in-the-loop gate** before destructive termination.
- **Critical trade-offs:** automated containment responds in seconds 24/7, but false positives risk production outages, attackers use low-and-slow evasion, and disabled log sources create blind spots.

### Slide 12: Six-team recommendations (Part 1 alignment)
- Maps `DevOpsTeam`, `RedTeam`, `ComplianceTeam`, `D-TransformationTeam`, `SalesTeam`, and `AdministrativeTeam` directly to their Part 1 D1–D4 subnets, security groups, and IAM permissions, anchored by a cross-cutting **Zero Trust** `[27]` baseline (GuardDuty `[9]`, Security Hub `[12]`, CloudTrail `[28]`, and `bedrock:InvokeModel` on named ARNs `[2]`, `[26]`).

## Sources
IEEE `[2]`, `[7]`–`[10]`, `[12]`, `[13]`, `[26]`–`[28]` in `references.md`.
