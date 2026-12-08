---
marp: true
theme: signal
paginate: true
size: 16:9
title: The Impact of AI on Cloud Computing (Group 2)
description: CMP020X308A Secure Cloud Computing, Portfolio 2 Part 2, Group 2
---

<!-- _class: lead -->
<!-- _paginate: false -->
<!-- _footer: "Week 11 · Tuesday 8 December 2026 · DB117" -->

<p class="kicker">CMP020X308A Secure Cloud Computing · Portfolio 2 · Group 2</p>

# The Impact of AI on Cloud Computing

## Smarter clouds, a bigger attack surface, and who is responsible

| Member | Student ID | Presents |
|---|---|---|
| Ali Ganji (group lead) | Z23599848 | Introduction · AI services in the cloud · Conclusion |
| Omar Fardin Aziz | A00025727 | AI for cloud security · Recommendations |
| Ahmed Layan | A00035389 | AI for cloud operations · AI-generated IaC |
| Issa Amtot | A00015038 | New threats · Shared responsibility · Governance |

<!--
ALI (0:00–0:15, ~35 words):
Good afternoon, everyone. We are Group 2. I'm Ali, and joining me today are Omar, Ahmed, and Issa. Together we'll examine how artificial intelligence impacts cloud computing, and we'll take your questions at the end.
-->

---

<!-- _header: "01 · Introduction" -->
<!-- _footer: "Presenter · Ali Ganji" -->

# AI and the cloud now depend on each other

<div class="cols-3">
<div class="card benefit">

### AI runs **on** the cloud
Models are trained and served on rented accelerators: Amazon SageMaker AI, Amazon Bedrock, GPU and Trainium instances.

</div>
<div class="card benefit">

### AI runs **inside** the cloud
Machine learning already drives threat detection, predictive scaling and metric anomaly detection.

</div>
<div class="card risk">

### AI is used **against** the cloud
Prompt injection, data leakage through AI tools, poisoned models, slopsquatting and AI-assisted phishing.

</div>
</div>

<div class="takeaway">Our question: how can a six-team company like the one in our coursework adopt AI in the cloud <em>securely</em>?</div>

<p class="src">Agenda: AI services → AI for security → AI for operations → threats, shared responsibility, governance → six-team recommendations</p>

<!--
ALI (0:15–1:05, ~110 words):
AI and cloud computing now depend on each other in three ways. First, AI runs on the cloud: few organisations buy GPU clusters, choosing instead to rent capacity through services like SageMaker AI and Bedrock. Second, AI runs inside the cloud: security and operations tools from our labs, such as GuardDuty and predictive scaling, already rely on machine learning. Third, AI is used against the cloud, giving attackers new leverage while creating new targets. Today we answer one question: how can a six-team organisation like our coursework company adopt AI securely? We will move from cloud AI services to AI-driven security, operations, emerging threats, governance, and practical team recommendations.
-->

---

<!-- _header: "02 · AI services in the cloud" -->
<!-- _footer: "Presenter · Ali Ganji" -->

# How cloud providers deliver AI

<div class="cols-wide">
<div>
<div class="stack">
  <div class="layer"><b>Applications</b><span>Ready-made assistants, e.g. <strong>Amazon Q</strong> (AWS, 2025n), grounded in company data with native access controls</span></div>
  <div class="layer"><b>Foundation models</b><span><strong>Amazon Bedrock</strong> (AWS, 2025k): one serverless API to multi-provider models, plus Guardrails and RAG Knowledge Bases</span></div>
  <div class="layer"><b>Build your own</b><span><strong>Amazon SageMaker AI</strong> &amp; <strong>Amazon EKS</strong> (AWS, 2025e): build, tune and run containerised GPU models (Week 10 link)</span></div>
  <div class="layer"><b>Infrastructure</b><span>GPU instances, AWS <strong>Trainium</strong> (training) and <strong>Inferentia</strong> (inference) custom silicon (AWS, 2025b)</span></div>
</div>
</div>
<div>

### What this means
- AI becomes a **managed service**: no data centre or GPU purchase needed
- Pay per hour (training) or **per token** (inference)
- **Control trade-off:** higher layers reduce ops effort, but customer control narrows (AWS, 2025e, 2025k)

</div>
</div>

<p class="src">Refs: AWS (2025b) Trainium &amp; Inferentia; AWS (2025e) SageMaker &amp; EKS; AWS (2025k) Bedrock; AWS (2025n) Amazon Q Business.</p>

<!--
ALI (1:05–2:00, ~127 words):
Cloud providers deliver AI as a four-layer stack, and on AWS it starts with infrastructure: GPU instances alongside AWS custom chips, Trainium for training and Inferentia for low-cost inference. Above that sits Amazon SageMaker AI for building, tuning, and deploying custom models, as well as containerised GPU training and inference orchestrated on Amazon EKS, connecting directly to our Week 10 Kubernetes work. Next is Amazon Bedrock, offering one serverless API across leading foundation models, paired with Guardrails to filter harmful outputs and Knowledge Bases for retrieval-augmented generation over internal documents. At the top sit ready-made assistants like Amazon Q. Ultimately, AI becomes a managed service billed per hour or per token: the higher you move up the stack, the less you manage, and the less you control.
-->

---

<!-- _header: "02 · AI services in the cloud" -->
<!-- _footer: "Presenter · Ali Ganji" -->

# What AI changes for cloud infrastructure

<div class="cols-wide">
<div>

- **Demand:** accelerated (AI) servers drive almost **half** of the net increase in data-centre electricity use (IEA, 2025)
- **Capacity:** scarce GPUs push teams toward reserved **EC2 Capacity Blocks for ML** and custom silicon (AWS, 2023, 2025b)
- **FinOps:** per-token inference scales with every prompt, requiring **cost allocation tags** and budgets (AWS, 2025g)
- **Security:** new high-value assets (**model weights, training data, prompts, logs**) need D4-grade **SSE-KMS**, TLS-only policies and least-privilege IAM (AWS, 2025i)

</div>
<div class="viz-box">
<p class="kicker" style="margin-bottom:6px;">Global data-centre electricity (IEA Base Case) (IEA, 2025)</p>
<svg viewBox="0 0 380 210" xmlns="http://www.w3.org/2000/svg" role="img" aria-label="IEA data-centre electricity demand 2024 to 2030">
  <rect x="0" y="0" width="380" height="210" fill="#fffdf8"/>
  <line x1="48" y1="162" x2="352" y2="162" stroke="#d6cfbf" stroke-width="1.5"/>
  <line x1="48" y1="92" x2="352" y2="92" stroke="#ebe6d9" stroke-width="1" stroke-dasharray="4 4"/>
  <line x1="48" y1="36" x2="352" y2="36" stroke="#ebe6d9" stroke-width="1" stroke-dasharray="4 4"/>
  <text x="42" y="166" text-anchor="end" font-family="IBM Plex Mono, monospace" font-size="11" fill="#5b6474">0</text>
  <text x="42" y="96" text-anchor="end" font-family="IBM Plex Mono, monospace" font-size="11" fill="#5b6474">500</text>
  <text x="42" y="40" text-anchor="end" font-family="IBM Plex Mono, monospace" font-size="11" fill="#5b6474">1000</text>
  <rect x="86" y="104" width="76" height="58" rx="3" fill="#127a5b"/>
  <text x="124" y="96" text-anchor="middle" font-family="Space Grotesk, sans-serif" font-weight="700" font-size="19" fill="#127a5b">415 TWh</text>
  <text x="124" y="180" text-anchor="middle" font-family="IBM Plex Sans, sans-serif" font-weight="600" font-size="13" fill="#0e1726">2024</text>
  <text x="124" y="196" text-anchor="middle" font-family="IBM Plex Mono, monospace" font-size="11" fill="#5b6474">~1.5% global</text>
  <rect x="230" y="30" width="76" height="132" rx="3" fill="#b3261e"/>
  <text x="268" y="22" text-anchor="middle" font-family="Space Grotesk, sans-serif" font-weight="700" font-size="19" fill="#b3261e">945 TWh</text>
  <text x="268" y="180" text-anchor="middle" font-family="IBM Plex Sans, sans-serif" font-weight="600" font-size="13" fill="#0e1726">2030 (proj.)</text>
  <text x="268" y="196" text-anchor="middle" font-family="IBM Plex Mono, monospace" font-size="11" fill="#5b6474">~3% · +15%/yr</text>
  <path d="M168 112 Q198 66 224 58" fill="none" stroke="#a8661a" stroke-width="2" stroke-dasharray="4 3"/>
  <polygon points="224,58 216,55 218,63" fill="#a8661a"/>
  <text x="195" y="54" text-anchor="middle" font-family="IBM Plex Mono, monospace" font-size="10.5" fill="#a8661a">~50% AI</text>
</svg>
<p style="font-size:13.5px; color:#5b6474; margin:6px 0 0;">Accelerated AI servers grow ~30%/yr, over 4x faster than overall electricity demand (IEA, 2025).</p>
</div>
</div>

<p class="src">Refs: AWS (2023) Capacity Blocks; AWS (2025b) Trainium/Inferentia; AWS (2025g) Cost Tags; AWS (2025i) S3 SSE-KMS; IEA (2025) Energy and AI.</p>

<!--
ALI (2:00–3:00, ~138 words):
AI also reshapes the physical and financial cloud underneath. According to the International Energy Agency's 2025 Energy and AI report, data centres consumed roughly 415 terawatt-hours in 2024, around 1.5 percent of global electricity. In its base case, demand more than doubles to 945 terawatt-hours by 2030—roughly 15 percent annual growth—with AI-focused accelerated servers driving almost half of that net increase. For cloud customers, this triggers three operational shifts. First, capacity: scarce GPUs push teams toward reserved EC2 Capacity Blocks for ML and custom silicon. Second, FinOps: per-token inference bills scale with every request, making cost-allocation tagging and budgets essential. Third, security: AI introduces sensitive new assets—model weights, training data, prompts, and logs—which require the exact same KMS encryption and S3 access controls we enforced in Deliverable 4. Next, Omar will show how AWS already uses AI to defend the cloud.
-->

---

<!-- _header: "03 · AI for cloud security" -->
<!-- _footer: "Presenter · Omar Fardin Aziz" -->

# Machine learning is already inside AWS security

| Service | What ML and automation do | Example finding |
|---|---|---|
| **Amazon GuardDuty** (AWS, 2025d) | Baselines CloudTrail, VPC Flow Logs and DNS logs; flags anomalies without host agents | EC2 instance calling a crypto-mining domain |
| **GuardDuty Extended Threat Detection** (AWS, 2025d) | Correlates weak signals over a **24h window** into one **Critical** attack sequence mapped to MITRE ATT&amp;CK | Stolen credentials → IAM escalation → S3 exfiltration |
| **Amazon Macie** (AWS, 2025m) | ML and pattern matching discover sensitive PII and keys in S3 (Lab 3 link) | Passport numbers in an unencrypted bucket |
| **Amazon Inspector** (AWS, 2025l) | Continuous CVE scanning across EC2, Lambda and **ECR container images** (Weeks 1 &amp; 10) | Critical CVE inside a container base image |
| **AWS Security Hub** (AWS, 2025j) | Aggregates findings and checks posture against **CIS, AWS FSBP &amp; NIST SP 800-53** | Single view of all six teams' findings |

<p class="src">Refs: AWS (2025d) GuardDuty; AWS (2025j) Security Hub; AWS (2025l) Inspector; AWS (2025m) Macie.</p>

<!--
OMAR (3:00–4:25, ~185 words):
Thanks, Ali. Even before an organisation deploys its own models, machine learning is already embedded inside AWS security services. Start with Amazon GuardDuty. Without needing agents on our servers, it baselines normal behaviour across CloudTrail management events, VPC Flow Logs, and DNS logs to catch anomalies like crypto-mining or unusual API calls. With GuardDuty Extended Threat Detection, AI correlates weak signals across resources over a 24-hour rolling window into a single Critical attack sequence finding mapped to MITRE ATT&CK, complete with an incident timeline—though S3 attack sequences require S3 Protection enabled. Alongside GuardDuty, Amazon Macie—which we used in Lab 3—applies machine learning and pattern matching to uncover exposed PII or credentials in S3 buckets. Amazon Inspector continuously scans EC2 instances, Lambda functions, and ECR container images for vulnerabilities, tying our Week 1 hardening to our Week 10 Docker and Kubernetes workloads. Finally, AWS Security Hub aggregates all of these findings into one view and evaluates our posture against CIS, AWS Foundational Security Best Practices, and NIST SP 800-53. Together, ML reduces alert fatigue by connecting subtle clues human analysts might miss.
-->

---

<!-- _header: "03 · AI for cloud security" -->
<!-- _footer: "Presenter · Omar Fardin Aziz" -->

# From detection to automated response

<div class="viz-box" style="margin-bottom:14px; padding:10px 14px;">
<svg viewBox="0 0 1080 128" xmlns="http://www.w3.org/2000/svg" role="img" aria-label="Event-driven SOAR pipeline from GuardDuty to SNS and human gate">
  <rect x="0" y="0" width="1080" height="128" fill="#fffdf8"/>
  <rect x="8" y="10" width="188" height="106" rx="4" fill="#fffdf8" stroke="#d6cfbf"/>
  <rect x="8" y="10" width="188" height="5" fill="#b3261e"/>
  <text x="20" y="38" font-family="Space Grotesk, sans-serif" font-weight="700" font-size="18" fill="#0e1726">1. Detect</text>
  <text x="20" y="60" font-family="IBM Plex Sans, sans-serif" font-size="13" fill="#243044">GuardDuty flags</text>
  <text x="20" y="79" font-family="IBM Plex Sans, sans-serif" font-size="13" fill="#243044">unusual EC2 role</text>
  <text x="20" y="98" font-family="IBM Plex Sans, sans-serif" font-size="13" fill="#243044">API calls (AWS, 2025d)</text>
  <text x="210" y="68" text-anchor="middle" font-family="IBM Plex Mono, monospace" font-size="22" fill="#5b6474">→</text>
  <rect x="226" y="10" width="188" height="106" rx="4" fill="#fffdf8" stroke="#d6cfbf"/>
  <rect x="226" y="10" width="188" height="5" fill="#243044"/>
  <text x="238" y="38" font-family="Space Grotesk, sans-serif" font-weight="700" font-size="18" fill="#0e1726">2. Aggregate</text>
  <text x="238" y="60" font-family="IBM Plex Sans, sans-serif" font-size="13" fill="#243044">Security Hub scores</text>
  <text x="238" y="79" font-family="IBM Plex Sans, sans-serif" font-size="13" fill="#243044">and prioritises the</text>
  <text x="238" y="98" font-family="IBM Plex Sans, sans-serif" font-size="13" fill="#243044">finding (AWS, 2025j)</text>
  <text x="428" y="68" text-anchor="middle" font-family="IBM Plex Mono, monospace" font-size="22" fill="#5b6474">→</text>
  <rect x="444" y="10" width="188" height="106" rx="4" fill="#fffdf8" stroke="#d6cfbf"/>
  <rect x="444" y="10" width="188" height="5" fill="#243044"/>
  <text x="456" y="38" font-family="Space Grotesk, sans-serif" font-weight="700" font-size="18" fill="#0e1726">3. Route</text>
  <text x="456" y="60" font-family="IBM Plex Sans, sans-serif" font-size="13" fill="#243044">EventBridge rule</text>
  <text x="456" y="79" font-family="IBM Plex Sans, sans-serif" font-size="13" fill="#243044">matches Critical /</text>
  <text x="456" y="98" font-family="IBM Plex Sans, sans-serif" font-size="13" fill="#243044">High sev. (AWS, 2025a)</text>
  <text x="646" y="68" text-anchor="middle" font-family="IBM Plex Mono, monospace" font-size="22" fill="#5b6474">→</text>
  <rect x="662" y="10" width="204" height="106" rx="4" fill="#fffdf8" stroke="#d6cfbf"/>
  <rect x="662" y="10" width="204" height="5" fill="#127a5b"/>
  <text x="674" y="38" font-family="Space Grotesk, sans-serif" font-weight="700" font-size="18" fill="#0e1726">4. Contain</text>
  <text x="674" y="60" font-family="IBM Plex Sans, sans-serif" font-size="13" fill="#243044">Lambda / SSM swaps</text>
  <text x="674" y="79" font-family="IBM Plex Sans, sans-serif" font-size="13" fill="#243044">quarantine SG &amp; revokes</text>
  <text x="674" y="98" font-family="IBM Plex Sans, sans-serif" font-size="13" fill="#243044">sessions (AWS, 2025a)</text>
  <text x="880" y="68" text-anchor="middle" font-family="IBM Plex Mono, monospace" font-size="22" fill="#5b6474">→</text>
  <rect x="896" y="10" width="176" height="106" rx="4" fill="#fffdf8" stroke="#d6cfbf"/>
  <rect x="896" y="10" width="176" height="5" fill="#a8661a"/>
  <text x="908" y="38" font-family="Space Grotesk, sans-serif" font-weight="700" font-size="18" fill="#0e1726">5. Notify &amp; Gate</text>
  <text x="908" y="60" font-family="IBM Plex Sans, sans-serif" font-size="13" fill="#243044">SNS alerts on-call;</text>
  <text x="908" y="79" font-family="IBM Plex Sans, sans-serif" font-size="13" fill="#243044">human approves</text>
  <text x="908" y="98" font-family="IBM Plex Sans, sans-serif" font-size="13" fill="#243044">action (AWS, 2025a)</text>
</svg>
</div>

<div class="cols">
<div class="card benefit">

### Benefits
- Containment in seconds, 24/7, across regions (AWS, 2025a, 2025c)
- Deterministic, logged playbooks mirror D2 SGs
- Analysts focus on forensics, not alert triage

</div>
<div class="card caution">

### Limits &amp; critical trade-offs
- False positives can disrupt healthy client workloads
- Blind if S3 Protection is off or attacks are low-and-slow (AWS, 2025d)
- **Human-in-the-loop** required for destructive actions

</div>
</div>

<p class="src">Refs: AWS (2025a) Automated Security Response; AWS (2025c) Well-Architected SEC10; AWS (2025d) GuardDuty; AWS (2025j) Security Hub.</p>

<!--
OMAR (4:25–5:45, ~176 words):
Detection alone is not enough when cloud attacks unfold in minutes, so teams pair ML detection with event-driven automated response. Suppose GuardDuty flags unusual API calls from a compromised EC2 role. That finding flows into AWS Security Hub, where an Amazon EventBridge rule matches its high severity and triggers an AWS Lambda function or Systems Manager Automation runbook. Within seconds, that playbook swaps the instance into a quarantine security group—the exact inverse of the per-team security groups we built in Deliverable 2—revokes the compromised IAM role sessions, and snapshots volumes for forensics, while Amazon SNS alerts the on-call engineer. This gives us consistent, logged containment around the clock, freeing analysts for genuine investigation. However, we must stay critical. Machine learning is not magic: false positives can isolate healthy production workloads, attackers adapt with low-and-slow evasion, and GuardDuty only sees what we switch on. That is why destructive actions like terminating instances must sit behind a human-in-the-loop approval gate. Next, Ahmed will examine how AI transforms day-to-day cloud operations.
-->

---

<!-- _header: "04 · AI for cloud operations" -->
<!-- _footer: "Presenter · Ahmed Layan" -->

# AIOps: from reacting to predicting

<div class="cols-wide">
<div>
<div class="card" style="margin-bottom:12px;">

### Reactive (what we built in Lab 9 / D3)
- **Target tracking:** scales out after average CPU passes 50%; scale-in took ~15 min
- Static CloudWatch thresholds demand constant manual tuning

</div>
<div class="card benefit">

### Predictive &amp; AIOps (ML-driven)
- **Predictive scaling (AWS, 2025f):** trains on up to 14 days of history (min 24h) to forecast **48h ahead**; proactively launches capacity before peaks
- **CloudWatch anomaly detection (AWS, 2025h):** builds dynamic expected bands (`ANOMALY_DETECTION_BAND`), cutting false alarms
- **Kubernetes &amp; RCA (Kubernetes, 2025):** container HPA plus AI log/trace correlation speeds root-cause analysis

</div>
</div>
<div class="viz-box">
<p class="kicker" style="margin-bottom:6px;">Scaling timing: Reactive vs Predictive (AWS, 2025f)</p>
<svg viewBox="0 0 380 230" xmlns="http://www.w3.org/2000/svg" role="img" aria-label="Reactive target tracking lag versus ML predictive scaling ahead of load">
  <rect x="0" y="0" width="380" height="230" fill="#fffdf8"/>
  <line x1="42" y1="184" x2="360" y2="184" stroke="#d6cfbf" stroke-width="1.5"/>
  <line x1="42" y1="30" x2="42" y2="184" stroke="#d6cfbf" stroke-width="1.5"/>
  <text x="195" y="204" text-anchor="middle" font-family="IBM Plex Mono, monospace" font-size="11" fill="#5b6474">Time (daily traffic peak)</text>
  <text x="16" y="108" text-anchor="middle" transform="rotate(-90 16 108)" font-family="IBM Plex Mono, monospace" font-size="11" fill="#5b6474">Capacity / Load</text>
  <path d="M46 160 L96 158 C122 156 140 62 172 56 C206 50 230 58 258 152 L352 158" fill="none" stroke="#0e1726" stroke-width="2.5"/>
  <path d="M46 154 L90 152 C110 148 122 48 158 46 L256 46 C270 46 280 148 352 148" fill="none" stroke="#127a5b" stroke-width="2.5"/>
  <path d="M46 164 L148 164 L154 78 L272 78 L286 164 L352 164" fill="none" stroke="#b3261e" stroke-width="2" stroke-dasharray="5 4"/>
  <text x="160" y="114" font-family="IBM Plex Mono, monospace" font-size="10.5" fill="#b3261e">Warm-up lag</text>
  <line x1="54" y1="18" x2="76" y2="18" stroke="#0e1726" stroke-width="2.5"/>
  <text x="82" y="22" font-family="IBM Plex Sans, sans-serif" font-size="11" fill="#0e1726">Actual load</text>
  <line x1="158" y1="18" x2="180" y2="18" stroke="#127a5b" stroke-width="2.5"/>
  <text x="186" y="22" font-family="IBM Plex Sans, sans-serif" font-size="11" fill="#127a5b">Predictive</text>
  <line x1="258" y1="18" x2="280" y2="18" stroke="#b3261e" stroke-width="2" stroke-dasharray="5 4"/>
  <text x="286" y="22" font-family="IBM Plex Sans, sans-serif" font-size="11" fill="#b3261e">Reactive</text>
</svg>
<p style="font-size:13px; color:#5b6474; margin:4px 0 0;">Predictive scaling handles recurring peaks; target tracking handles scale-in and unexpected spikes (AWS, 2025f).</p>
</div>
</div>

<div class="takeaway">Best practice: combine predictive scaling (forecasts) with target tracking (surprises and scale-in) (AWS, 2025f).</div>

<p class="src">Refs: AWS (2025f) EC2 Predictive Scaling; AWS (2025h) CloudWatch Anomaly Detection; Kubernetes (2025) HPA.</p>

<!--
AHMED (5:45–7:15, ~196 words):
In our D3 build from Lab 9, we configured reactive target tracking on EC2 Auto Scaling to add instances once average CPU passed 50%. It works, but new instances only launch after a spike begins, and our scale-in took around 15 minutes. Similarly, static CloudWatch alarms need constant manual tuning as traffic changes. AIOps shifts this from reacting to predicting. Amazon EC2 Auto Scaling predictive scaling uses machine learning to analyse daily and weekly patterns across up to 14 days of history, requiring at least 24 hours of data, and forecasts load 48 hours ahead, launching capacity before demand hits. Because predictive scaling does not scale in during forecast mode, AWS recommends combining it with target tracking so forecasts handle recurring patterns while reactive rules handle unexpected surges, just like Kubernetes HorizontalPodAutoscaler handles pod-level bursts. For monitoring, CloudWatch anomaly detection learns an expected band around a metric and alarms only when behaviour breaks outside it, cutting false alarms. And AI log and trace correlation speeds up root-cause analysis. Of course, forecasts still depend on historical data, so one-off events like a product launch always need reactive safeguards.
-->

---

<!-- _header: "04 · AI for cloud operations" -->
<!-- _footer: "Presenter · Ahmed Layan" -->

# AI-generated Terraform: fast, but not trusted by default

<div class="cols">
<div>

### What can go wrong
- **Insecure defaults:** SSH open to `0.0.0.0/0`, `"Action": "*"`, public S3 buckets—all forbidden by our Part 1 brief
- **Hallucinations (Spracklen et al., 2025):** 16 code LLMs across 576k samples invented **5.2%** (commercial) and **21.7%** (open-source) non-existent packages—enabling **slopsquatting**
- **Over-confidence (Perry et al., 2023):** developers with AI assistants wrote less secure code yet believed it was more secure

</div>
<div>

### Four-stage IaC guardrail pipeline (Lab 7)

<div class="flow" style="flex-direction:column; gap:6px; margin:6px 0;">
  <div class="step warn"><b>1 · AI draft</b>Prompt specifies our D1–D4 security controls</div>
  <div class="step"><b>2 · fmt + validate (HashiCorp, 2025)</b><code>terraform fmt</code> and <code>terraform validate</code></div>
  <div class="step"><b>3 · Policy scan (Palo Alto Networks and Aqua Security, 2025)</b>Checkov or Trivy blocks open CIDRs, wildcards &amp; unencrypted S3</div>
  <div class="step ok"><b>4 · Human PR review (HashiCorp, 2025)</b>Peer-reviewed <code>terraform plan</code> applied by least-privilege CI</div>
</div>

</div>
</div>

<p class="src">Refs: HashiCorp (2025) Terraform; Palo Alto Networks and Aqua Security (2025) Checkov &amp; Trivy; Perry et al. (2023); Spracklen et al. (2025).</p>

<!--
AHMED (7:15–8:45, ~201 words):
AI coding assistants can generate a Terraform VPC, security group, or IAM policy in seconds, which is tempting under tight sprint deadlines. However, models reproduce insecure patterns from their training data—like opening SSH to 0.0.0.0/0, granting wildcard Action star permissions, or leaving S3 buckets public, all of which our Part 1 brief strictly forbids. Research shows two deeper risks. First, Spracklen and colleagues at USENIX Security 2025 tested 16 code LLMs across 576,000 samples and found that at least 5.2% of packages suggested by commercial models and 21.7% by open-source models did not exist. Attackers can register those invented names in a supply-chain attack called slopsquatting. Second, Perry and colleagues at ACM CCS 2023 showed developers using AI assistants wrote less secure code yet felt more confident it was secure. Our answer is to treat AI-generated Terraform like an untrusted junior pull request using a four-stage guardrail pipeline: start with an AI draft constrained by our security requirements, run terraform fmt and terraform validate, scan for misconfigurations with Checkov or Trivy, and require human review of the terraform plan before CI applies it using a least-privilege role. That covers operations and builds—now I'll hand over to Issa to examine the new threats and governance challenges AI introduces.
-->

---

<!-- _header: "05 · New threats and risks" -->
<!-- _footer: "Presenter · Issa Amtot" -->

# New threats: attacks with AI, and attacks on AI

<div class="cols">
<div class="card risk">

### Attackers using AI
- **NCSC (2024):** AI will **almost certainly** (90–99%) raise cyber-attack volume and impact
- **CSA (2024):** misconfiguration, weak IAM &amp; insecure APIs remain top cloud risks—now exploited faster
- Convincing phishing, deepfake voice aimed at admins, and automated cloud recon

</div>
<div class="card risk">

### Attacks on AI systems (OWASP, 2024; MITRE, 2025)
- **LLM01 Prompt injection:** hidden instructions in docs or web pages
- **LLM02 Info disclosure:** Samsung staff leaked source code into ChatGPT (Gurman, 2023)
- **LLM04 Data &amp; model poisoning:** corrupted training or RAG data
- **LLM06 Excessive agency:** over-privileged AI agents (violates Lab 4 least privilege)
- **LLM10 Unbounded consumption:** token / compute "denial of wallet"

</div>
</div>

<p class="src">Refs: CSA (2024); Gurman (2023); MITRE (2025) ATLAS; NCSC (2024); OWASP (2024) LLM Top 10 2025.</p>

<!--
ISSA (8:45–9:55, ~152 words):
Thank you, Ahmed. AI changes cloud security from two directions: attackers using AI, and attackers targeting AI systems themselves. On the first side, the UK National Cyber Security Centre assesses AI will almost certainly increase the volume and impact of cyber attacks by supercharging phishing, deepfake voice impersonation aimed at cloud administrators, and faster reconnaissance. Meanwhile, the Cloud Security Alliance's 2024 Top Threats report confirms that misconfiguration, weak IAM, and insecure APIs remain our biggest cloud exposures. On the second side, the OWASP Top 10 for LLM Applications 2025 and MITRE ATLAS map threats against models directly. LLM01 Prompt Injection hides malicious instructions inside documents a model reads. LLM02 Sensitive Information Disclosure was shown in 2023 when Samsung banned generative AI after engineers pasted proprietary source code into ChatGPT. Add LLM04 data poisoning, LLM06 excessive agency, which mirrors Lab 4's least-privilege lesson, and LLM10 unbounded consumption, or denial of wallet.
-->

---

<!-- _header: "05 · Shared responsibility for AI" -->
<!-- _footer: "Presenter · Issa Amtot" -->

# Shared responsibility still applies, but it shifts

<div class="matrix">
  <div class="s1"><b>Scope 1</b>Consumer app<br>public chatbot</div>
  <div class="s2"><b>Scope 2</b>Enterprise app<br>SaaS with AI</div>
  <div class="s3"><b>Scope 3</b>Pre-trained API<br>Amazon Bedrock</div>
  <div class="s4"><b>Scope 4</b>Fine-tuned model<br>own training data</div>
  <div class="s5"><b>Scope 5</b>Self-trained<br>SageMaker AI</div>
</div>
<div class="gradient-bar"></div>
<div class="gradient-label"><span>provider manages more</span><span>customer owns more: data, model, training pipeline (AWS, 2024)</span></div>

<div class="cols" style="margin-top:14px;">
<div class="card">

### Always the customer's job (Rose et al., 2020)
- Data classification &amp; what enters prompts
- Per-request IAM &amp; private VPC endpoints (never implicit agent trust)
- CloudTrail logging, guardrails &amp; output checks

</div>
<div class="card benefit">

### Provider's job (e.g. Bedrock) (AWS, 2024)
- Physical, network and isolated model hosting
- AWS confirms Bedrock does not use customer prompts or completions to train AWS models or share them with third parties

</div>
</div>

<p class="src">Refs: AWS (2024) GenAI Scoping Matrix &amp; Bedrock Data Protection; AWS (2025e) SageMaker AI; Rose et al. (2020) NIST SP 800-207.</p>

<!--
ISSA (9:55–11:05, ~157 words):
Does AI replace the AWS Shared Responsibility Model? No—it shifts where the line sits. AWS's Generative AI Security Scoping Matrix divides deployments into five scopes, from Scope 1 public consumer chatbots and Scope 2 enterprise SaaS apps, to Scope 3 pre-trained APIs like Amazon Bedrock, Scope 4 fine-tuned models, and Scope 5 self-trained models in SageMaker AI. Moving from Scope 1 to Scope 5 gives your organisation more control, but also full ownership of training data, model weights, and pipelines. In Scope 3, AWS secures the hosting layer and confirms Bedrock does not use customer prompts or completions to train its models or share them with third-party providers. Yet three controls never leave the customer: data classification, IAM, and output logging and guardrails. Following NIST SP 800-207 Zero Trust Architecture, we must never trust an AI agent implicitly—every model invocation needs per-request IAM checks and private VPC endpoints.
-->

---

<!-- _header: "06 · Governance, ethics and sustainability" -->
<!-- _footer: "Presenter · Issa Amtot" -->

# Governance, ethics and sustainability

<div class="cols">
<div class="card">

### Law, standards and regulation
- **UK GDPR (ICO, 2023):** lawful basis, data minimisation, mandatory DPIA, explainability and Art. 22 human review
- **EU AI Act (European Union, 2024; Pinsent Masons, 2026):** prohibitions (Feb 2025) &amp; GPAI rules (Aug 2025) apply; 2026 Digital Omnibus sets high-risk rules to **2 Dec 2027** (Annex III) &amp; **2 Aug 2028** (Annex I)
- **ISO/IEC 27017 (ISO, 2015):** defines shared CSP/CSC cloud security controls for global EU-serving firms

</div>
<div class="card benefit">

### Ethics and sustainability
- **Bias &amp; fairness:** scenario **"trusted digital identities for new starters"** demands bias audits, explainability and human oversight (ICO, 2023; European Union, 2024)
- **Energy (IEA, 2025):** global data-centre demand projected to roughly double by 2030
- Use **Trainium / Inferentia** (AWS, 2025b), right-sized models, low-carbon regions and AWS carbon tracking

</div>
</div>

<p class="src">Refs: AWS (2025b); European Union (2024); ICO (2023); IEA (2025); ISO (2015); Pinsent Masons (2026).</p>

<!--
ISSA (11:05–12:15, ~151 words):
Finally, responsible cloud AI requires legal compliance, ethical oversight, and sustainable architecture. Under UK GDPR and ICO guidance, personal data in AI demands a lawful basis, data minimisation, a DPIA for high-risk processing, and Article 22 human review. ISO/IEC 27017 clarifies shared cloud controls, while the EU AI Act reaches global firms serving EU clients—prohibitions applied in February 2025 and GPAI rules in August 2025, with the 2026 Digital Omnibus shifting high-risk deadlines to December 2027 and August 2028. In our scenario, trusted digital identities for new starters carry clear fairness and bias risks requiring human oversight. On sustainability, the IEA projects data-centre electricity demand roughly doubling by 2030, so we should use efficient Trainium or Inferentia chips, lower-carbon regions, and AWS carbon-tracking tools. I'll now hand over to Omar for our six-team recommendations.
-->

---

<!-- _header: "07 · Recommendations" -->
<!-- _footer: "Presenter · Omar Fardin Aziz" -->

# Secure AI adoption across our six teams

<table class="compact">
<thead>
<tr><th>Team</th><th>Part 1 Placement &amp; IAM</th><th>Scenario Task</th><th>Secure AI Control</th></tr>
</thead>
<tbody>
<tr><td>DevOpsTeam</td><td>Private (SSM/EIC) · Scoped IaC IAM</td><td>Client migrations &amp; automation</td><td>AI Terraform via PR, <code>validate</code>, Checkov/Trivy &amp; plan review (Spracklen et al., 2025; Perry et al., 2023; Palo Alto Networks and Aqua Security, 2025; HashiCorp, 2025); predictive + target scaling (AWS, 2025f)</td></tr>
<tr><td>RedTeam</td><td>Isolated test subnet · Non-prod IAM</td><td>Anomaly &amp; threat resilience</td><td>Test AI features against OWASP LLM Top 10 &amp; MITRE ATLAS pre-release (OWASP, 2024; MITRE, 2025)</td></tr>
<tr><td>ComplianceTeam</td><td>Private (NAT only) · Audit read IAM</td><td>Regulatory &amp; audit oversight</td><td>DPIAs, EU AI Act risk mapping (ICO, 2023; European Union, 2024; Pinsent Masons, 2026); Amazon Macie scans on AI S3 buckets (AWS, 2025m)</td></tr>
<tr><td>D-TransformationTeam</td><td>Private subnet · <strong>Read + Write</strong> IAM</td><td>Build 3rd-party platforms</td><td>Bedrock via PrivateLink, Guardrails &amp; SSE-KMS Knowledge Bases (AWS, 2024, 2025i, 2025k)</td></tr>
<tr><td>SalesTeam</td><td>Public (IGW/ALB) · <strong>Read-only</strong> IAM</td><td>Client cloud consultation</td><td>Approved enterprise AI only (Scope 2/3); block public chatbot pastes (Scope 1) (Gurman, 2023; AWS, 2024)</td></tr>
<tr><td>AdministrativeTeam</td><td>Private/SSM + MFA · Governance IAM</td><td>Trusted starter IDs &amp; ops</td><td>Bias/human review on starter IDs (ICO, 2023); deepfake awareness (NCSC, 2024); AI budgets &amp; tags (AWS, 2025g)</td></tr>
</tbody>
</table>

<div class="takeaway" style="font-size:17.5px; margin-top:8px;">Cross-cutting Zero Trust baseline (Rose et al., 2020): GuardDuty Extended Threat Detection (AWS, 2025d), Security Hub (AWS, 2025j), CloudTrail (AWS, 2025o), and least-privilege <code>bedrock:InvokeModel</code> on named ARNs only (AWS, 2024, 2025k).</div>

<p class="src">Refs: AWS (2024–2025o); European Union (2024); Gurman (2023); HashiCorp (2025); ICO (2023); MITRE (2025); NCSC (2024); OWASP (2024); Palo Alto Networks &amp; Aqua (2025); Perry et al. (2023); Pinsent Masons (2026); Rose et al. (2020); Spracklen et al. (2025).</p>

<!--
OMAR (12:15–13:15, ~141 words):
To bring this together, here is how our six teams adopt AI while keeping Part 1's network and IAM boundaries. I'll highlight two teams. First, our DevOpsTeam, automating secure client migrations: AI-drafted Terraform only ships through pull requests, Checkov or Trivy scans, and human plan review—never open SSH or wildcards. Second, our SalesTeam, in the public subnet with read-only IAM advising new clients: use approved enterprise AI only, never paste client data into public chatbots. For the remaining teams, RedTeam runs isolated OWASP and ATLAS tests; ComplianceTeam audits AI from their private subnet using Macie and DPIAs; D-TransformationTeam builds third-party Bedrock platforms via private endpoints; and AdministrativeTeam governs starter identities and AI budgets. Across all six teams, enforce one Zero Trust baseline: GuardDuty Extended Threat Detection, Security Hub, CloudTrail, and bedrock:InvokeModel on named ARNs only. Ali will now conclude our presentation.
-->

---

<!-- _header: "08 · Conclusion" -->
<!-- _footer: "Presenter · Ali Ganji" -->

# Conclusion and future trends

<div class="cols">
<div class="card">

### What we found
- **Smarter cloud:** ML speeds threat detection (AWS, 2025d), predictive scaling (AWS, 2025f) and IaC delivery (HashiCorp, 2025)
- **Wider attack surface:** models, prompts, training data, hallucinated packages (Spracklen et al., 2025) and agents (OWASP, 2024)
- **Shifting responsibility:** provider controls shift by scope (AWS, 2024), but IAM, KMS and logging stay ours (Rose et al., 2020)

</div>
<div class="card benefit">

### What comes next
- **Agentic AI:** autonomous API agents demand strict Zero Trust ARNs (OWASP, 2024; Rose et al., 2020)
- **AI-SecOps baseline:** ML triage + EventBridge containment with human approval (AWS, 2025a, 2025d)
- **Energy &amp; chips:** ~945 TWh by 2030 (IEA, 2025) drives custom silicon (AWS, 2025b)
- **EU AI Act &amp; EKS:** Dec 2027 / Aug 2028 deadlines (European Union, 2024; Pinsent Masons, 2026); containerised AI needs Inspector &amp; Pod Identity (AWS, 2025e, 2025l)

</div>
</div>

<div class="takeaway">Treat AI like any cloud workload: Zero Trust least privilege, SSE-KMS encryption, CloudTrail logging and human review.</div>

<p class="src">Refs: AWS (2024, 2025a, 2025b, 2025d, 2025e, 2025f, 2025l); European Union (2024); HashiCorp (2025); IEA (2025); OWASP (2024); Pinsent Masons (2026); Rose et al. (2020); Spracklen et al. (2025).</p>

<!--
ALI (13:15–14:00, ~110 words):
To conclude: AI makes cloud infrastructure smarter through ML threat detection, predictive scaling, and faster IaC builds, yet expands the attack surface across models, prompts, data, and agents. Shared responsibility never disappears; it simply shifts up and down the stack. Looking ahead, autonomous agentic AI makes Zero Trust least privilege critical, AI-SecOps will become standard, and energy and chip supply will constrain growth alongside the EU AI Act's 2027 and 2028 high-risk deadlines. Meanwhile, containerised AI workloads on Kubernetes and EKS will demand strict pod identity and image scanning. Treat AI like any cloud workload: least privilege, encryption, logging, and human review. Thank you. We're happy to take your questions.
-->

---

<!-- _class: refs-slide -->
<!-- _header: "References (Harvard)" -->
<!-- _footer: "Group 2 · Full bibliography in references.md" -->

<h1 style="font-size:30px; margin-bottom:6px;">References</h1>

<div class="refs">

<p>AWS (2023) <em>Amazon EC2 Capacity Blocks for ML</em>. Available at: <a href="https://aws.amazon.com/ec2/capacity-blocks/">https://aws.amazon.com/ec2/capacity-blocks/</a> (Accessed: 4 Dec 2026).</p>
<p>AWS (2024) <em>GenAI Security Scoping Matrix &amp; Bedrock Data Protection</em>. Available at: <a href="https://aws.amazon.com/ai/security/generative-ai-scoping-matrix/">https://aws.amazon.com/ai/security/generative-ai-scoping-matrix/</a> &amp; <a href="https://docs.aws.amazon.com/bedrock/latest/userguide/data-protection.html">https://docs.aws.amazon.com/bedrock/latest/userguide/data-protection.html</a> (Accessed: 4 Dec 2026).</p>
<p>AWS (2025a) <em>Automated Security Response on AWS</em>. Available at: <a href="https://docs.aws.amazon.com/solutions/latest/automated-security-response-on-aws/solution-overview.html">https://docs.aws.amazon.com/solutions/latest/automated-security-response-on-aws/solution-overview.html</a> (Accessed: 8 Dec 2026).</p>
<p>AWS (2025b) <em>AWS Trainium and Inferentia</em>. Available at: <a href="https://aws.amazon.com/ai/machine-learning/trainium/">https://aws.amazon.com/ai/machine-learning/trainium/</a> &amp; <a href="https://aws.amazon.com/machine-learning/inferentia/">https://aws.amazon.com/machine-learning/inferentia/</a> (Accessed: 4 Dec 2026).</p>
<p>AWS (2025c) <em>Well-Architected Framework: Incident Response (SEC10)</em>. Available at: <a href="https://docs.aws.amazon.com/wellarchitected/latest/security-pillar/incident-response.html">https://docs.aws.amazon.com/wellarchitected/latest/security-pillar/incident-response.html</a> (Accessed: 8 Dec 2026).</p>
<p>AWS (2025d) <em>GuardDuty Extended Threat Detection</em>. Available at: <a href="https://docs.aws.amazon.com/guardduty/latest/ug/guardduty-extended-threat-detection.html">https://docs.aws.amazon.com/guardduty/latest/ug/guardduty-extended-threat-detection.html</a> (Accessed: 4 Dec 2026).</p>
<p>AWS (2025e) <em>SageMaker HyperPod Clusters with Amazon EKS</em>. Available at: <a href="https://docs.aws.amazon.com/sagemaker/latest/dg/hyperpod-eks.html">https://docs.aws.amazon.com/sagemaker/latest/dg/hyperpod-eks.html</a> (Accessed: 4 Dec 2026).</p>
<p>AWS (2025f) <em>Predictive scaling for EC2 Auto Scaling</em>. Available at: <a href="https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-predictive-scaling.html">https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-predictive-scaling.html</a> (Accessed: 4 Dec 2026).</p>
<p>AWS (2025g) <em>Using AWS cost allocation tags</em>. Available at: <a href="https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/cost-allocation-tags.html">https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/cost-allocation-tags.html</a> (Accessed: 4 Dec 2026).</p>
<p>AWS (2025h) <em>Using CloudWatch anomaly detection</em>. Available at: <a href="https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Anomaly_Detection.html">https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Anomaly_Detection.html</a> (Accessed: 4 Dec 2026).</p>
<p>AWS (2025i) <em>Server-side encryption with KMS (SSE-KMS)</em>. Available at: <a href="https://docs.aws.amazon.com/AmazonS3/latest/userguide/serv-side-encrypt-usings3-kms-key.html">https://docs.aws.amazon.com/AmazonS3/latest/userguide/serv-side-encrypt-usings3-kms-key.html</a> (Accessed: 4 Dec 2026).</p>
<p>AWS (2025j) <em>What are Security Hub and Security Hub CSPM?</em> Available at: <a href="https://docs.aws.amazon.com/securityhub/latest/userguide/what-is-securityhub.html">https://docs.aws.amazon.com/securityhub/latest/userguide/what-is-securityhub.html</a> (Accessed: 4 Dec 2026).</p>
<p>AWS (2025k) <em>What is Amazon Bedrock?</em> Available at: <a href="https://docs.aws.amazon.com/bedrock/latest/userguide/what-is.html">https://docs.aws.amazon.com/bedrock/latest/userguide/what-is.html</a> (Accessed: 4 Dec 2026).</p>
<p>AWS (2025l) <em>What is Amazon Inspector?</em> Available at: <a href="https://docs.aws.amazon.com/inspector/latest/user/what-is-inspector.html">https://docs.aws.amazon.com/inspector/latest/user/what-is-inspector.html</a> (Accessed: 4 Dec 2026).</p>
<p>AWS (2025m) <em>What is Amazon Macie?</em> Available at: <a href="https://docs.aws.amazon.com/macie/latest/user/what-is-macie.html">https://docs.aws.amazon.com/macie/latest/user/what-is-macie.html</a> (Accessed: 4 Dec 2026).</p>
<p>AWS (2025n) <em>What is Amazon Q Business?</em> Available at: <a href="https://docs.aws.amazon.com/amazonq/latest/business-use-guide/what-is.html">https://docs.aws.amazon.com/amazonq/latest/business-use-guide/what-is.html</a> (Accessed: 4 Dec 2026).</p>
<p>AWS (2025o) <em>What is AWS CloudTrail?</em> Available at: <a href="https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-user-guide.html">https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-user-guide.html</a> (Accessed: 4 Dec 2026).</p>
<p>CSA (2024) <em>Top Threats to Cloud Computing 2024</em>. Available at: <a href="https://cloudsecurityalliance.org/research/working-groups/top-threats/">https://cloudsecurityalliance.org/research/working-groups/top-threats/</a> (Accessed: 4 Dec 2026).</p>
<p>European Union (2024) <em>Regulation (EU) 2024/1689 (Artificial Intelligence Act)</em>. Available at: <a href="https://eur-lex.europa.eu/eli/reg/2024/1689/oj">https://eur-lex.europa.eu/eli/reg/2024/1689/oj</a> (Accessed: 4 Dec 2026).</p>
<p>Gurman, M. (2023) 'Samsung bans staff's AI use after spotting ChatGPT data leak', <em>Bloomberg</em>, 2 May. Available at: <a href="https://www.bloomberg.com/news/articles/2023-05-02/samsung-bans-chatgpt-and-other-generative-ai-use-by-staff-after-leak">https://www.bloomberg.com/news/articles/2023-05-02/samsung-bans-chatgpt-and-other-generative-ai-use-by-staff-after-leak</a> (Accessed: 8 Dec 2026).</p>
<p>HashiCorp (2025) <em>Terraform Documentation</em>. Available at: <a href="https://developer.hashicorp.com/terraform/docs">https://developer.hashicorp.com/terraform/docs</a> (Accessed: 4 Dec 2026).</p>
<p>ICO (2023) <em>Guidance on AI and data protection</em>. Available at: <a href="https://ico.org.uk/for-organisations/uk-gdpr-guidance-and-resources/artificial-intelligence/guidance-on-ai-and-data-protection/">https://ico.org.uk/for-organisations/uk-gdpr-guidance-and-resources/artificial-intelligence/guidance-on-ai-and-data-protection/</a> (Accessed: 4 Dec 2026).</p>
<p>IEA (2025) <em>Energy and AI</em>. Paris: IEA. Available at: <a href="https://www.iea.org/reports/energy-and-ai">https://www.iea.org/reports/energy-and-ai</a> (Accessed: 4 Dec 2026).</p>
<p>ISO (2015) <em>ISO/IEC 27017:2015 Cloud security controls</em>. Available at: <a href="https://www.iso.org/standard/43757.html">https://www.iso.org/standard/43757.html</a> (Accessed: 4 Dec 2026).</p>
<p>Kubernetes (2025) <em>Horizontal Pod Autoscaling</em>. Available at: <a href="https://kubernetes.io/docs/tasks/run-application/horizontal-pod-autoscale/">https://kubernetes.io/docs/tasks/run-application/horizontal-pod-autoscale/</a> (Accessed: 4 Dec 2026).</p>
<p>MITRE (2025) <em>ATLAS: Adversarial Threat Landscape for AI Systems</em>. Available at: <a href="https://atlas.mitre.org/">https://atlas.mitre.org/</a> (Accessed: 4 Dec 2026).</p>
<p>NCSC (2024) <em>The near-term impact of AI on the cyber threat</em>. London: NCSC. Available at: <a href="https://www.ncsc.gov.uk/report/impact-of-ai-on-cyber-threat">https://www.ncsc.gov.uk/report/impact-of-ai-on-cyber-threat</a> (Accessed: 4 Dec 2026).</p>
<p>OWASP (2024) <em>OWASP Top 10 for LLM Applications 2025</em>. Available at: <a href="https://genai.owasp.org/llm-top-10/">https://genai.owasp.org/llm-top-10/</a> (Accessed: 4 Dec 2026).</p>
<p>Palo Alto Networks and Aqua Security (2025) <em>Checkov &amp; Trivy Terraform Docs</em>. Available at: <a href="https://www.checkov.io/2.The%20Assessments/Terraform%20Scanning.html">https://www.checkov.io/2.The%20Assessments/Terraform%20Scanning.html</a> &amp; <a href="https://trivy.dev/latest/docs/target/terraform/">https://trivy.dev/latest/docs/target/terraform/</a> (Accessed: 4 Dec 2026).</p>
<p>Perry, N. et al. (2023) 'Do users write more insecure code with AI assistants?', <em>Proc. ACM CCS '23</em>, pp. 2785–2799. Available at: <a href="https://doi.org/10.1145/3576915.3623157">https://doi.org/10.1145/3576915.3623157</a> (Accessed: 4 Dec 2026).</p>
<p>Pinsent Masons (2026) 'Law delaying EU high-risk AI rules finalised', <em>Out-Law News</em>. Available at: <a href="https://www.pinsentmasons.com/out-law/news/law-delaying-eu-high-risk-ai-rules-finalised">https://www.pinsentmasons.com/out-law/news/law-delaying-eu-high-risk-ai-rules-finalised</a> (Accessed: 4 Dec 2026).</p>
<p>Rose, S. et al. (2020) <em>Zero Trust Architecture (NIST SP 800-207)</em>. Gaithersburg, MD: NIST. Available at: <a href="https://doi.org/10.6028/NIST.SP.800-207">https://doi.org/10.6028/NIST.SP.800-207</a> (Accessed: 4 Dec 2026).</p>
<p>Spracklen, J. et al. (2025) 'Package hallucinations by code generating LLMs', <em>Proc. USENIX Security '25</em>, pp. 3687–3706. Available at: <a href="https://www.usenix.org/conference/usenixsecurity25/presentation/spracklen">https://www.usenix.org/conference/usenixsecurity25/presentation/spracklen</a> (Accessed: 4 Dec 2026).</p>

</div>

<!--
Reference slide (shown, not presented verbally). Full bibliography in Harvard format is in references.md.
-->

---

<!-- _header: "Contribution of each member" -->
<!-- _footer: "Required by the module leader: write None for any member who did not contribute" -->

# Who did what

| Member | Student ID | Responsibilities | Contributed |
|---|---|---|---|
| **Ali Ganji** (group lead) | Z23599848 | Planning, private GitHub repo, theme &amp; SVG visuals, Slides 1–4 &amp; 13, Harvard refs, final PDF build | Yes |
| **Omar Fardin Aziz** | A00025727 | Research &amp; delivery: AI for cloud security, SOAR response, six-team recommendations (Slides 5, 6, 12) | Yes |
| **Ahmed Layan** | A00035389 | Research &amp; delivery: AIOps, predictive scaling, AI-generated Terraform &amp; guardrails (Slides 7, 8) | Yes |
| **Issa Amtot** | A00015038 | Research &amp; delivery: New AI threats, shared responsibility, UK GDPR/EU AI Act &amp; sustainability (Slides 9–11) | Yes |

<div class="card" style="margin-top:14px;">

### AI use declaration
Generative AI assistants (Claude and Gemini / Antigravity) were used during planning to structure the GitHub repository, summarise the module brief and lectures, refine slide visuals, and draft speaker notes. Every statistic, technical claim, legal date, and Harvard citation was independently verified against official AWS, IEA, NCSC, NIST, OWASP, ICO, and EU sources (`docs/ai-use-declaration.md`).

</div>

<!--
Contributions & AI Use Declaration slide (shown, not presented verbally).
-->
