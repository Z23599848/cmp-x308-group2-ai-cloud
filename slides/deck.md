---
marp: true
theme: signal
paginate: true
size: 16:9
title: The Impact of AI on Cloud Computing (Group 2)
description: CMP020X308A Secure Cloud Computing, Portfolio 2 Part 2, Group 2
---

<!--
HOW TO EDIT THIS DECK
- Each slide is separated by a line with three dashes.
- The footer of every slide names the presenter. Only edit the slides you own.
- Speaker notes are HTML comments under each slide. Write yours in your own words.
- Build locally with `npm run build`, or push and let GitHub Actions build the PDF.
-->

<!-- _class: lead -->
<!-- _paginate: false -->
<!-- _footer: "Week 11 · Tuesday 8 December 2026 · DB117" -->

<p class="kicker">CMP020X308A Secure Cloud Computing · Portfolio 2 · Group 2</p>

# The Impact of AI on Cloud Computing

## Smarter clouds, a bigger attack surface, and who is responsible

| Member | Student ID | Presents |
|---|---|---|
| Ali Ganji (group lead) | [ID] | Introduction · AI services in the cloud · Conclusion |
| Omar Fardin Aziz | [ID] | AI for cloud security · Recommendations |
| Ahmed Layan | [ID] | AI for cloud operations · AI-generated IaC |
| Issa Amtot | [ID] | New threats · Shared responsibility · Governance |

<!--
ALI (about 15 seconds)
Good afternoon. We are Group 2. I'm Ali, and with me are Omar, Ahmed and Issa.
Our topic is the impact of AI on cloud computing. Each of us will present one part,
and we'll take questions together at the end.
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
Prompt injection, data leakage through AI tools, poisoned models and AI-assisted phishing.

</div>
</div>

<div class="takeaway">Our question: how can a company like the one in our coursework adopt AI in the cloud <em>securely</em>?</div>

<p class="src">Agenda: AI services → AI for security → AI for operations → threats, shared responsibility, governance → recommendations</p>

<!--
ALI (about 50 seconds)
AI and cloud computing now depend on each other in three ways.
First, AI runs on the cloud. Very few companies buy their own GPU clusters. They rent capacity
through services like SageMaker AI and Bedrock and pay for what they use.
Second, AI runs inside the cloud. Many security and operations services we used in our labs
already rely on machine learning, for example GuardDuty and predictive auto scaling.
Third, AI is used against the cloud. Attackers use it, and AI systems themselves become new targets.
So the question we answer today is how a company like the one in our coursework scenario,
with its six teams, can adopt AI in the cloud securely.
We'll go from services, to security, to operations, to the new risks and governance,
and finish with recommendations.
-->

---

<!-- _header: "02 · AI services in the cloud" -->
<!-- _footer: "Presenter · Ali Ganji" -->

# How cloud providers deliver AI

<div class="cols-wide">
<div>
<div class="stack">
  <div class="layer"><b>Applications</b><span>Ready-made assistants, e.g. Amazon Q, built into tools staff already use</span></div>
  <div class="layer"><b>Foundation models</b><span><strong>Amazon Bedrock</strong>: one API to models from Amazon, Anthropic, Meta, Mistral and others, plus Guardrails and Knowledge Bases (RAG)</span></div>
  <div class="layer"><b>Build your own</b><span><strong>Amazon SageMaker AI</strong>: build, train, tune and deploy custom models</span></div>
  <div class="layer"><b>Infrastructure</b><span>GPU instances, AWS <strong>Trainium</strong> (training) and <strong>Inferentia</strong> (inference) chips, high-bandwidth networking</span></div>
</div>
</div>
<div>

### What this means
- AI becomes a **managed service**: no data centre or GPU purchase needed
- Pay per hour (training) or **per token** (inference)
- The higher the layer, the less the customer manages, and the less they control

</div>
</div>

<p class="src">Sources: AWS (2025a) Amazon Bedrock User Guide; AWS (2025b) Amazon SageMaker AI; AWS (2025c) AWS Trainium</p>

<!--
ALI (about 55 seconds)
Cloud providers deliver AI as a stack. On AWS it looks like this.
At the bottom is infrastructure: GPU instances, and AWS's own chips, Trainium for training
and Inferentia for inference.
Above that is SageMaker AI, for teams that want to build and train their own models.
Then Bedrock, which gives one API to foundation models from several providers.
It also adds Guardrails, which filter harmful content and sensitive data, and Knowledge Bases,
which let a model answer from a company's own documents.
At the top are ready-made assistants like Amazon Q.
The key point is that AI has become a managed service you pay for per hour or per token.
The higher up the stack you go, the less you manage, but also the less you control.
That trade-off comes back when Issa talks about shared responsibility.
-->

---

<!-- _header: "02 · AI services in the cloud" -->
<!-- _footer: "Presenter · Ali Ganji" -->

# What AI changes for cloud infrastructure

<div class="cols-wide">
<div>

- **Demand:** accelerated (AI) servers account for almost **half** of the projected growth in data-centre electricity use
- **Capacity:** GPUs are scarce, so providers sell reserved capacity (e.g. EC2 Capacity Blocks for ML) and build custom chips
- **Cost:** inference cost grows with every request, so AI spend needs tagging, budgets and right-sizing (FinOps)
- **Security:** new high-value assets appear: **model weights, training data, prompts and logs**. They must be inventoried, tagged, encrypted and access-controlled like any customer data

</div>
<div class="card caution">
<p class="kicker">Data-centre electricity (IEA)</p>
<div class="stat">415<small> TWh in 2024</small></div>
<p>about 1.5% of global electricity</p>
<div class="stat risk">945<small> TWh by 2030</small></div>
<p>IEA Base Case, about 15% growth per year</p>
</div>
</div>

<p class="src">Sources: IEA (2025) Energy and AI; AWS (2023) EC2 Capacity Blocks for ML</p>

<!--
ALI (about 60 seconds)
AI also changes the infrastructure underneath the cloud.
The International Energy Agency estimates data centres used about 415 terawatt-hours in 2024,
around 1.5% of the world's electricity. In its base case that more than doubles to about
945 terawatt-hours by 2030, and accelerated servers for AI are almost half of that growth.
For customers this shows up in three ways. Capacity: GPUs are scarce, so AWS sells reserved
blocks of GPU time and builds its own chips. Cost: every inference request costs money,
so AI spend has to be tagged and budgeted like any other workload.
And security, which is the focus of this module: AI creates new high-value assets.
Model weights, training data, prompts and logs all need to be inventoried, tagged and encrypted,
just like the customer data we protected in our own Terraform build.
Now Omar will show how AI is already used to protect the cloud.
-->

---

<!-- _header: "03 · AI for cloud security" -->
<!-- _footer: "Presenter · Omar Fardin Aziz" -->

# Machine learning is already inside AWS security

| Service | What ML and automation do | Example finding |
|---|---|---|
| **Amazon GuardDuty** | Learns normal behaviour from CloudTrail, VPC Flow Logs and DNS logs; flags anomalies and known threats | EC2 instance talking to a crypto-mining domain |
| **GuardDuty Extended Threat Detection** | AI/ML correlates signals across resources and time into one **attack sequence** finding, mapped to MITRE ATT&CK | Stolen credentials → privilege change → S3 data access |
| **Amazon Macie** | Machine learning and pattern matching discover sensitive data in S3 | Passport numbers in an unencrypted bucket |
| **Amazon Inspector** | Continuous, automated vulnerability scanning with a risk score | Critical CVE on a web-server AMI |
| **AWS Security Hub** | Aggregates findings and checks against benchmarks | One view of every team's findings |

<p class="src">Sources: AWS (2025d) GuardDuty Extended Threat Detection; AWS (2025e) Amazon Macie; AWS (2025f) Amazon Inspector</p>

<!--
OMAR: write your own speaker notes here (about 90 seconds, roughly 200 words).
Key points to cover in your own words:
- GuardDuty baselines normal activity and flags anomalies; it needs no agents for the core log sources.
- Extended Threat Detection: multi-stage attacks become one Critical "attack sequence" finding with a timeline.
- Why ML matters: correlates weak signals a human analyst would miss; reduces alert fatigue.
- Macie and Inspector: link to our Lab 3 (Macie) and to protecting customer data.
See research/02-ai-for-cloud-security.md for sources and Q&A prep.
-->

---

<!-- _header: "03 · AI for cloud security" -->
<!-- _footer: "Presenter · Omar Fardin Aziz" -->

# From detection to automated response

<div class="flow">
  <div class="step hot"><b>Detect</b>GuardDuty finding: unusual API calls from an EC2 role</div>
  <div class="arrow">→</div>
  <div class="step"><b>Aggregate</b>Security Hub collects and prioritises</div>
  <div class="arrow">→</div>
  <div class="step"><b>Route</b>EventBridge rule matches high severity</div>
  <div class="arrow">→</div>
  <div class="step ok"><b>Respond</b>Lambda swaps in a quarantine security group, revokes role sessions</div>
  <div class="arrow">→</div>
  <div class="step ok"><b>Notify</b>SNS alert to the on-call team</div>
</div>

<div class="cols">
<div class="card benefit">

### Benefits
- Response in seconds, 24/7, across regions
- Same playbook every time, fully logged
- Analysts spend time investigating, not triaging alerts

</div>
<div class="card caution">

### Limits
- False positives and false negatives; attackers adapt ("low and slow")
- Detects only what is switched on (no S3 Protection → no S3 attack sequences)
- Keep a human approval step for destructive actions

</div>
</div>

<p class="src">Sources: AWS (2025d) GuardDuty Extended Threat Detection; Amazon EventBridge and AWS Lambda documentation</p>

<!--
OMAR: write your own speaker notes here (about 80 seconds).
Key points:
- Walk the flow left to right using one example finding.
- Link to our build: quarantine SG idea mirrors the per-team SGs from D2.
- Be critical: ML is not magic; coverage depends on what is enabled; keep humans in the loop.
-->

---

<!-- _header: "04 · AI for cloud operations" -->
<!-- _footer: "Presenter · Ahmed Layan" -->

# AIOps: from reacting to predicting

<div class="cols">
<div class="card">

### Reactive (what we built in Lab 9)
- **Target tracking:** add instances when average CPU passes 50%
- New instances arrive **after** the spike starts
- Static CloudWatch thresholds need constant tuning

</div>
<div class="card benefit">

### Predictive (ML-driven)
- **EC2 Auto Scaling predictive scaling:** ML forecasts load from past daily and weekly patterns and adds capacity **before** the spike (needs at least 24 hours of history)
- **CloudWatch anomaly detection:** ML learns an expected band for a metric and alarms only when it leaves the band
- AI assistants help find root causes across logs, metrics and traces

</div>
</div>

<div class="takeaway">Best practice: combine predictive scaling with target tracking, so the forecast handles the pattern and the reactive policy handles surprises.</div>

<p class="src">Sources: AWS (2025g) Predictive scaling for Amazon EC2 Auto Scaling; AWS (2025h) CloudWatch anomaly detection</p>

<!--
AHMED: write your own speaker notes here (about 90 seconds).
Key points:
- Contrast with our D3 build (target tracking at 50% CPU, scale-in took about 15 minutes).
- Predictive scaling learns daily/weekly patterns; good for predictable client traffic.
- Anomaly detection bands vs static thresholds; fewer false alarms.
- Risk: a forecast is only as good as its history; unusual events still need reactive policies.
-->

---

<!-- _header: "04 · AI for cloud operations" -->
<!-- _footer: "Presenter · Ahmed Layan" -->

# AI-generated Terraform: fast, but not trusted by default

<div class="cols">
<div>

### What can go wrong
- **Insecure defaults:** SSH open to `0.0.0.0/0`, `"Action": "*"`, public S3 buckets: exactly what our portfolio brief forbids
- **Hallucinations:** invented resources, arguments or packages. Spracklen et al. (2025): at least **5.2%** (commercial models) and **21.7%** (open-source models) of suggested packages did not exist, an opening for "slopsquatting"
- **Over-confidence:** developers with an AI assistant wrote less secure code but believed it was more secure (Perry et al., 2023)

</div>
<div>

### Guardrail pipeline

<div class="flow" style="flex-direction:column; gap:6px;">
  <div class="step warn"><b>1 · AI draft</b>Prompt includes our security requirements</div>
  <div class="step"><b>2 · fmt + validate</b><code>terraform fmt</code>, <code>terraform validate</code></div>
  <div class="step"><b>3 · Policy scan</b>Checkov or Trivy flags open ports, wildcards, no encryption</div>
  <div class="step ok"><b>4 · Human review</b><code>terraform plan</code> reviewed in a pull request, then CI applies with a least-privilege role</div>
</div>

</div>
</div>

<p class="src">Sources: Spracklen et al. (2025); Perry et al. (2023); Checkov (2025); HashiCorp (2025) Terraform documentation</p>

<!--
AHMED: write your own speaker notes here (about 90 seconds).
Key points:
- AI tools can write a VPC or security group in seconds; that is useful.
- But the code reflects whatever it learned, including insecure examples.
- Explain package hallucination and why it is a supply-chain risk.
- Our guardrail: treat AI output like a junior engineer's pull request.
-->

---

<!-- _header: "05 · New threats and risks" -->
<!-- _footer: "Presenter · Issa Amtot" -->

# New threats: attacks with AI, and attacks on AI

<div class="cols">
<div class="card risk">

### Attackers using AI
- The NCSC assesses AI will **almost certainly** increase the volume and impact of cyber attacks
- More convincing phishing and deepfake voice aimed at cloud admins
- Faster reconnaissance of exposed cloud resources

</div>
<div class="card risk">

### Attacks on AI systems (OWASP LLM Top 10, 2025)
- **LLM01 Prompt injection:** hidden instructions in a document or web page
- **LLM02 Sensitive information disclosure:** e.g. Samsung staff pasting source code into ChatGPT (2023)
- **LLM04 Data and model poisoning**
- **LLM06 Excessive agency:** an AI agent with too many permissions
- **LLM10 Unbounded consumption:** "denial of wallet"

</div>
</div>

<p class="src">Sources: NCSC (2024); OWASP (2024) Top 10 for LLM Applications 2025; Gurman (2023); MITRE (2025) ATLAS</p>

<!--
ISSA: write your own speaker notes here (about 70 seconds).
Key points:
- Two sides: AI helps attackers; AI systems are new targets.
- Explain indirect prompt injection with one simple example.
- Samsung case: data leaves the company through a public AI tool.
- Excessive agency links straight back to least privilege from Lab 4.
-->

---

<!-- _header: "05 · Shared responsibility for AI" -->
<!-- _footer: "Presenter · Issa Amtot" -->

# Shared responsibility still applies, but it shifts

<div class="matrix">
  <div class="s1"><b>Scope 1</b>Consumer app<br>public chatbot</div>
  <div class="s2"><b>Scope 2</b>Enterprise app<br>SaaS with AI features</div>
  <div class="s3"><b>Scope 3</b>Pre-trained model<br>Bedrock API</div>
  <div class="s4"><b>Scope 4</b>Fine-tuned model<br>own data on a base model</div>
  <div class="s5"><b>Scope 5</b>Self-trained model<br>SageMaker AI</div>
</div>
<div class="gradient-bar"></div>
<div class="gradient-label"><span>provider manages more</span><span>customer owns more: data, model, training pipeline</span></div>

<div class="cols" style="margin-top:18px;">
<div class="card">

### Always the customer's job
- Data classification and what goes into prompts
- IAM: who can invoke which model
- Logging, guardrails and checking outputs

</div>
<div class="card benefit">

### Provider's job (e.g. Bedrock)
- Physical, network and hosting security
- AWS states Bedrock does not use prompts and completions to train AWS models or share them with third parties

</div>
</div>

<p class="src">Sources: AWS (2024) Generative AI Security Scoping Matrix; AWS (2025i) Bedrock data protection; AWS (n.d.) Shared Responsibility Model</p>

<!--
ISSA: write your own speaker notes here (about 70 seconds).
Key points:
- Same model as the module's shared responsibility topic, applied to AI.
- Moving from scope 1 to scope 5, the customer owns more.
- Some things never move to the provider: data classification, IAM, logging.
-->

---

<!-- _header: "06 · Governance, ethics and sustainability" -->
<!-- _footer: "Presenter · Issa Amtot" -->

# Governance, ethics and sustainability

<div class="cols">
<div>

### Law and regulation
- **UK GDPR (ICO guidance):** lawful basis, data minimisation, DPIA for high-risk AI processing, explainability, rights on automated decisions
- **EU AI Act (Regulation (EU) 2024/1689):** risk-based. Prohibitions apply since Feb 2025 and general-purpose AI rules since Aug 2025. The 2026 Digital Omnibus moved high-risk obligations to Dec 2027 / Aug 2028
- Relevant to a **global** company with EU clients

</div>
<div>

### Ethics and sustainability
- **Bias and transparency:** e.g. AI used for "trusted digital identities for new starters" must be fair, explainable and overseen by a human
- **Energy:** data-centre demand set to roughly double by 2030 (IEA)
- Choose efficient chips (Inferentia, Trainium), right-sized models and lower-carbon regions; track with the AWS Customer Carbon Footprint Tool

</div>
</div>

<p class="src">Sources: ICO (2023); European Union (2024); Pinsent Masons (2026); IEA (2025)</p>

<!--
ISSA: write your own speaker notes here (about 70 seconds).
Key points:
- UK GDPR still applies to any personal data in prompts or training sets.
- EU AI Act timeline; why a global company cares.
- Link to the scenario: identity checks for new starters are a fairness risk.
- Sustainability is part of responsible cloud use, not an extra.
-->

---

<!-- _header: "07 · Recommendations" -->
<!-- _footer: "Presenter · Omar Fardin Aziz" -->

# Recommendations for our company's six teams

| Team | How to adopt AI securely |
|---|---|
| **DevOpsTeam** | AI-written Terraform only through pull requests, Checkov or Trivy scans and human plan review; predictive scaling for client workloads |
| **RedTeam** | Test every AI feature against the OWASP LLM Top 10 and MITRE ATLAS before go-live |
| **ComplianceTeam** | DPIAs for AI use; map AI systems to EU AI Act risk levels; run Macie on training-data buckets |
| **D-TransformationTeam** | Build client GenAI on Bedrock through private VPC endpoints, with Guardrails and KMS-encrypted knowledge bases |
| **SalesTeam** | Approved enterprise AI tools only; never paste client data into public chatbots (Scope 1) |
| **AdministrativeTeam** | AI acceptable-use policy, deepfake and phishing awareness, budgets and tags for AI spend |

<div class="takeaway">Across all teams: GuardDuty with Extended Threat Detection, Security Hub, CloudTrail, and least-privilege <code>bedrock:InvokeModel</code> on named model ARNs only.</div>

<!--
OMAR: write your own speaker notes here (about 70 seconds).
Key points:
- Tie each recommendation back to the earlier sections.
- Pick two rows to explain in detail; summarise the rest.
- The cross-cutting line is the main message.
-->

---

<!-- _header: "08 · Conclusion" -->
<!-- _footer: "Presenter · Ali Ganji" -->

# Conclusion and future trends

<div class="cols">
<div>

### What we found
- AI makes the cloud **smarter**: faster detection, predictive scaling, faster builds
- AI also **expands the attack surface**: models, prompts, data and agents
- Shared responsibility does not disappear; it **shifts** with the service you choose

</div>
<div>

### What comes next
- **Agentic AI** operating cloud resources: least privilege matters more than ever
- AI-assisted security operations as standard
- Energy and chip supply limiting AI growth
- Regulation maturing (EU AI Act high-risk rules from 2027)

</div>
</div>

<div class="takeaway">Treat AI like any other cloud workload: least privilege, encryption, logging and human review.</div>

<!--
ALI (about 40 seconds)
To conclude. AI makes the cloud smarter: it detects threats faster, scales ahead of demand and speeds up building.
But it also expands the attack surface, because models, prompts, data and AI agents are all new things to protect.
Shared responsibility doesn't go away, it shifts depending on how much of the AI stack you take on.
Looking ahead, AI agents that can change cloud resources themselves make least privilege even more important,
and energy and regulation will shape how fast AI in the cloud can grow.
Our main message: treat AI like any other cloud workload, with least privilege, encryption, logging and human review.
Thank you. We're happy to take your questions.
-->

---

<!-- _header: "References (Harvard)" -->
<!-- _footer: "Group 2 · Full list with access dates in references.md" -->

# References

<div class="refs">

<p>AWS (2023) <em>Announcing Amazon EC2 Capacity Blocks for ML</em>. Available at: https://aws.amazon.com/ec2/capacityblocks/</p>
<p>AWS (2024) <em>Generative AI Security Scoping Matrix</em>. Available at: https://aws.amazon.com/ai/security/generative-ai-scoping-matrix/</p>
<p>AWS (2025a) <em>What is Amazon Bedrock?</em> Available at: https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-bedrock.html</p>
<p>AWS (2025b) <em>Amazon SageMaker AI</em>. Available at: https://aws.amazon.com/sagemaker-ai/</p>
<p>AWS (2025c) <em>AWS Trainium</em>. Available at: https://aws.amazon.com/ai/machine-learning/trainium/</p>
<p>AWS (2025d) <em>GuardDuty Extended Threat Detection</em>. Available at: https://docs.aws.amazon.com/guardduty/latest/ug/guardduty-extended-threat-detection.html</p>
<p>AWS (2025e) <em>What is Amazon Macie?</em> Available at: https://docs.aws.amazon.com/macie/latest/user/what-is-macie.html</p>
<p>AWS (2025f) <em>What is Amazon Inspector?</em> Available at: https://docs.aws.amazon.com/inspector/latest/user/what-is-inspector.html</p>
<p>AWS (2025g) <em>Predictive scaling for Amazon EC2 Auto Scaling</em>. Available at: https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-predictive-scaling.html</p>
<p>AWS (2025h) <em>Using CloudWatch anomaly detection</em>. Available at: https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Anomaly_Detection.html</p>
<p>AWS (2025i) <em>Data protection in Amazon Bedrock</em>. Available at: https://docs.aws.amazon.com/bedrock/latest/userguide/data-protection.html</p>
<p>AWS (n.d.) <em>Shared Responsibility Model</em>. Available at: https://aws.amazon.com/compliance/shared-responsibility-model/</p>
<p>Checkov (2025) <em>Checkov documentation</em>. Available at: https://www.checkov.io/</p>
<p>European Union (2024) Regulation (EU) 2024/1689 (Artificial Intelligence Act). <em>Official Journal of the European Union</em>, L series, 12 July.</p>
<p>Gurman, M. (2023) 'Samsung bans staff's AI use after spotting ChatGPT data leak', <em>Bloomberg</em>, 2 May.</p>
<p>HashiCorp (2025) <em>Terraform documentation</em>. Available at: https://developer.hashicorp.com/terraform/docs</p>
<p>ICO (2023) <em>Guidance on AI and data protection</em>. Wilmslow: Information Commissioner's Office.</p>
<p>IEA (2025) <em>Energy and AI</em>. Paris: International Energy Agency.</p>
<p>MITRE (2025) <em>ATLAS: Adversarial Threat Landscape for AI Systems</em>. Available at: https://atlas.mitre.org/</p>
<p>NCSC (2024) <em>The near-term impact of AI on the cyber threat</em>. London: National Cyber Security Centre.</p>
<p>OWASP (2024) <em>OWASP Top 10 for LLM Applications 2025</em>. Available at: https://genai.owasp.org/llm-top-10/</p>
<p>Perry, N., Srivastava, M., Kumar, D. and Boneh, D. (2023) 'Do users write more insecure code with AI assistants?', <em>Proceedings of ACM CCS 2023</em>, pp. 2785–2799.</p>
<p>Pinsent Masons (2026) <em>Law delaying EU high-risk AI rules finalised</em>. Out-Law News.</p>
<p>Spracklen, J. et al. (2025) 'We have a package for you! A comprehensive analysis of package hallucinations by code generating LLMs', <em>34th USENIX Security Symposium</em>, pp. 3687–3706.</p>

</div>

---

<!-- _header: "Contribution of each member" -->
<!-- _footer: "Required by the module leader: write None for any member who did not contribute" -->

# Who did what

| Member | Responsibilities | Contributed |
|---|---|---|
| **Ali Ganji** (group lead) | Planning and task split, GitHub repo, slide theme and structure, introduction, AI services in the cloud, conclusion, final PDF upload | [confirm] |
| **Omar Fardin Aziz** | Research and slides: AI for cloud security, automated response, recommendations for the six teams | [confirm] |
| **Ahmed Layan** | Research and slides: AIOps and predictive scaling, AI-generated Terraform and guardrails | [confirm] |
| **Issa Amtot** | Research and slides: new threats, shared responsibility for AI, governance, ethics and sustainability | [confirm] |

<p>AI use declaration: a generative AI tool was used to help plan the project and draft the first slide outline. All content was checked against the cited sources and rewritten by the group. Details in <code>docs/ai-use-declaration.md</code>.</p>
