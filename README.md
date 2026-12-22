# M365 Copilot Security Lab

A hands-on Microsoft 365 Copilot security, governance, adoption, and administration lab built with fictional data and non-production resources.

This project explores how Microsoft 365 Copilot can be approached from both an **IT administration** and **cybersecurity/governance** perspective, including identity security, responsible AI use, data handling, user adoption, security readiness, and PowerShell automation.

> **Lab Environment**
>
> This repository is an independent educational project. It does not contain employer data, production tenant information, real employee information, credentials, or proprietary organizational configurations.

---

## Project Overview

Deploying generative AI in an organization involves more than enabling a tool.

A responsible Microsoft 365 Copilot deployment should consider areas such as:

- Identity and access security
- AI governance
- Data handling
- User permissions
- Responsible AI use
- Security awareness
- User training and adoption
- Administrative automation
- Ongoing security review

The purpose of this lab is to explore those areas through a combination of documentation, fictional security scenarios, sample datasets, PowerShell automation, and hands-on labs.

---

## Project Goals

This lab is designed to help develop practical experience with:

- Microsoft 365 Copilot deployment planning
- AI governance
- Identity security
- Multifactor authentication concepts
- Data protection
- Secure AI adoption
- PowerShell automation
- Security reporting
- User training
- Responsible AI practices
- Technical documentation

The project will continue to evolve as additional security and governance scenarios are explored.

---

## Repository Structure

```text
m365-copilot-security-lab/
│
├── README.md
│
├── docs/
│   ├── rollout-plan.md
│   ├── architecture.md
│   └── adoption-strategy.md
│
├── governance/
│   ├── ai-acceptable-use-policy.md
│   ├── data-handling-standard.md
│   └── security-checklist.md
│
├── labs/
│   ├── 01-identity-security/
│   │   └── README.md
│   │
│   ├── 02-copilot-security-readiness/
│   │   └── README.md
│   │
│   └── 03-data-access-oversharing/
│       └── README.md
│
├── scripts/
│   ├── Get-MFAStatus.ps1
│   ├── Test-CopilotSecurityReadiness.ps1
│   └── Test-DataOversharing.ps1
│
├── sample-data/
│   ├── fictional-users.csv
│   ├── fictional-copilot-users.csv
│   └── fictional-sharepoint-permissions.csv
│
└── reports/
    ├── mfa-audit-report.csv
    ├── copilot-readiness-report.csv
    └── oversharing-audit-report.csv

```

---

# Documentation

The `docs/` directory contains the strategic portion of the project.

### Rollout Plan

`docs/rollout-plan.md`

Explores a fictional Microsoft 365 Copilot rollout approach covering planning, security readiness, governance, pilot deployment, training, and broader adoption.

### Architecture

`docs/architecture.md`

Documents the conceptual relationship between users, identity, Microsoft 365 access, Copilot, organizational data, and security controls.

### Adoption Strategy

`docs/adoption-strategy.md`

Explores how practical use cases, department-specific training, security awareness, and continuous improvement can support responsible Copilot adoption.

---

# Governance

The `governance/` directory contains fictional governance artifacts created specifically for this lab.

### AI Acceptable Use Policy

`governance/ai-acceptable-use-policy.md`

Defines a fictional framework for:

- Appropriate AI use
- Prohibited activities
- User responsibilities
- Human review
- Security reporting
- Responsible AI practices

### AI Data Handling Standard

`governance/data-handling-standard.md`

Explores:

- Authorized data use
- Data minimization
- Information sensitivity
- Credential protection
- File handling
- AI-generated output
- Unexpected data exposure

### Security Readiness Checklist

`governance/security-checklist.md`

Provides a structured review framework covering identity, data security, AI governance, output validation, training, and incident readiness.

---

# Hands-On Security Labs

This repository includes three hands-on PowerShell labs designed to
explore identity security, Copilot readiness, and data access governance.

All exercises use fictional datasets and run without connecting to
production Microsoft 365 environments.

## Lab 01: Identity Security Foundation

**Status: Completed**

This lab demonstrates how PowerShell can analyze fictional Microsoft
365 identity information and identify accounts requiring MFA review.

### Key Features

- Fictional MFA status analysis
- User filtering
- MFA adoption calculations
- Department-level summaries
- Automated CSV security reporting

### Lab Files

- [Lab Documentation](labs/01-identity-security/README.md)
- [PowerShell Script](scripts/Get-MFAStatus.ps1)
- [Sample Dataset](sample-data/fictional-users.csv)
- [Generated Report](reports/mfa-audit-report.csv)

---

## Lab 02: Copilot Security Readiness

**Status: Completed**

This lab expands the identity-security assessment into a fictional
multi-control Microsoft 365 Copilot readiness assessment.

### Readiness Checks

- MFA enabled
- Copilot access
- AI training completed
- Security review completed

### Key Features

- Multiple readiness checks
- Automated review-reason identification
- Input validation
- Readiness calculations
- Department-level analysis
- Automated CSV reporting

### Lab Files

- [Lab Documentation](labs/02-copilot-security-readiness/README.md)
- [PowerShell Script](scripts/Test-CopilotSecurityReadiness.ps1)
- [Sample Dataset](sample-data/fictional-copilot-users.csv)
- [Generated Report](reports/copilot-readiness-report.csv)

---

## Lab 03: Data Access and Oversharing

**Status: Completed**

This lab demonstrates how PowerShell can analyze fictional SharePoint
file-sharing configurations and identify potential oversharing risks.

The assessment considers data sensitivity alongside sharing scope,
external access, and permission levels.

### Key Features

- Data classification analysis
- Sharing-scope evaluation
- External-sharing checks
- Permission-level analysis
- Lab-defined risk classifications
- Security findings and recommendations
- Department-level risk summaries
- Automated CSV reporting

### Risk Classifications

- HIGH
- MEDIUM
- LOW
- REVIEW

These classifications are educational examples, not official
Microsoft security ratings.

### Lab Files

- [Lab Documentation](labs/03-data-access-oversharing/README.md)
- [PowerShell Script](scripts/Test-DataOversharing.ps1)
- [Sample Dataset](sample-data/fictional-sharepoint-permissions.csv)
- [Generated Report](reports/oversharing-audit-report.csv)

---

## Technical Progression

The three labs demonstrate a progression through different areas
of Microsoft 365 security.

| Lab | Security Focus | Technical Application |
|---|---|---|
| 01 | Identity Security | MFA auditing |
| 02 | Copilot Readiness | Multi-control assessment |
| 03 | Data Security | Oversharing risk analysis |

Together, these labs demonstrate how PowerShell can be used to
process security-related information, apply assessment rules,
identify potential concerns, and generate structured reports.

All assessments are simulated and use fictional information.


# Security and Privacy Approach

This repository follows several basic lab principles.

### No Production Data

The project should not contain:

- Real employee records
- Employer information
- Production tenant identifiers
- Internal URLs
- Customer information
- Authentication credentials
- Access tokens
- API secrets
- Private keys
- Proprietary configurations
- Internal security documentation

### Fictional Data by Default

Technical exercises use synthetic identities, departments, configurations, and security scenarios.

### Data Minimization

Only information necessary to demonstrate a technical concept should be included.

### Human Review

AI-generated code, documentation, recommendations, and configurations should be reviewed before being relied upon or used in another environment.

---

# Prompt Library

The `prompts/` directory contains fictional Copilot prompt examples designed to explore practical AI adoption across different business functions.

Current categories include:

- Accounting
- Human Resources
- Operations
- Information Technology

The examples are intended for educational demonstration and should not contain real organizational or employee information.

---

# Project Roadmap

## Foundation

- [x] Create repository structure
- [x] Develop rollout documentation
- [x] Document conceptual architecture
- [x] Develop adoption strategy

## Governance

- [x] AI Acceptable Use Policy
- [x] AI Data Handling Standard
- [ ] Copilot Security Readiness Checklist

## Technical Labs

- [x] Lab 01: Identity Security Foundation
- [x] Create fictional identity dataset
- [x] Build MFA PowerShell audit
- [x] Generate security report
- [x] Lab 02: Copilot Security Readiness
- [x] Create fictional Copilot readiness dataset
- [x] Build Copilot readiness PowerShell assessment
- [x] Generate Copilot readiness report
- [ ] Lab 03: Data Access and Oversharing

## Adoption

- [ ] Expand department-specific prompt examples
- [ ] Add responsible prompting examples
- [ ] Add AI security-awareness scenarios

## Future Technical Exploration

Potential future areas include:

- Copilot security readiness
- Permissions and oversharing
- Identity and access controls
- Data classification
- Information protection
- Security reporting
- Microsoft Graph PowerShell
- Administrative automation

---

# Skills Practiced

This project provides hands-on practice across several technical and governance areas.

### Security

- Identity security concepts
- MFA analysis
- Access governance
- Data handling
- AI security
- Security readiness

### Microsoft 365

- Microsoft 365 Copilot concepts
- AI governance
- Identity and access concepts
- Microsoft 365 administration concepts

### Automation

- PowerShell
- CSV processing
- Conditional logic
- Data filtering
- Data grouping
- Custom PowerShell objects
- Report generation

### Governance and Adoption

- AI acceptable-use guidance
- Data-handling standards
- Security checklists
- User adoption planning
- Training strategy
- Responsible AI practices

---

# Disclaimer

This repository is an independent educational lab.

All users, departments, configurations, scenarios, and datasets used in this project are fictional or synthetic.

Nothing in this repository should be interpreted as:

- An official Microsoft security assessment
- Microsoft certification guidance
- Legal advice
- Regulatory guidance
- A compliance determination
- A production deployment recommendation
- The policy or configuration of any real organization

Organizations deploying Microsoft 365 Copilot should evaluate their own security, compliance, privacy, licensing, governance, data, and operational requirements.

---

## Author

**Destiny Jones**

IT Engineer | Microsoft 365 | AI Governance | Security & Automation

This project documents my hands-on learning across Microsoft 365 Copilot administration, AI governance, cybersecurity, PowerShell, and secure AI adoption.
