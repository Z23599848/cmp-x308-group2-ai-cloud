# 02 · AI for cloud security

**Owner:** Omar Fardin Aziz · **Slides:** 5, 6 · **Time:** about 3:00

> Starter notes from Ali so you're not starting from zero. Please check each source, add your
> own example, and write the speaker notes in `slides/deck.md` in your own words.

## Starting points

### Slide 5: ML inside AWS security services
- **GuardDuty** analyses CloudTrail management events, VPC Flow Logs and DNS logs. It uses threat
  intelligence plus anomaly detection (ML) to flag things like crypto-mining, credential misuse,
  or unusual API calls from new locations.
- **Extended Threat Detection** (AWS 2025d) correlates signals across data sources, resources and
  time into one **attack sequence** finding. These are rated **Critical**, include a timeline,
  are mapped to MITRE ATT&CK, and come with remediation guidance. It's on by default at no extra
  cost. S3 attack sequences need S3 Protection enabled.
- **Macie** uses ML and pattern matching to find sensitive data (PII, credentials) in S3. We used
  it in Lab 3.
- **Inspector**: automated, continuous vulnerability scanning of EC2, container images and Lambda.
- **Security Hub**: aggregates findings and runs best-practice checks (e.g. AWS Foundational
  Security Best Practices, CIS).

### Slide 6: automated response
- Typical pattern: GuardDuty → Security Hub → EventBridge rule → Lambda or Systems Manager
  Automation → quarantine (swap the security group), revoke the role session, snapshot for
  forensics → SNS notification.
- Critical angle: false positives can cause outages, attackers adapt, coverage depends on what's
  enabled, and a human should approve destructive steps.

## Ideas to make it yours
- Pick **one** example finding and walk it through the whole flow.
- Connect it to our D2 per-team security groups: a "quarantine SG" with no inbound or outbound rules.

## Q&A prep
- *What can GuardDuty miss?* Activity in sources that aren't enabled, slow attacks that look
  normal, and insider misuse that stays inside the allowed permissions.
- *Why not automate everything?* An automated mistake can take down production; keep human
  approval for destructive actions.

## Slide 12: recommendations (also yours)
Use the table in the deck. Pick two teams to explain in detail (e.g. DevOpsTeam and
SalesTeam) and summarise the rest. End with the cross-cutting baseline line.

## Sources
AWS 2025d, e, f; Amazon EventBridge and AWS Lambda documentation (add exact pages if you use them).
