# Microsoft 365 Copilot Security Awareness Scenarios

## Overview

This document presents fictional scenarios designed to help
users recognize security and data-handling concerns when
using Microsoft 365 Copilot.

The scenarios reinforce the governance principles explored
throughout the M365 Copilot Security Lab.

---

## Scenario 1: Overshared Confidential Document

### Situation

A fictional employee discovers that a confidential
department document is accessible to a much broader
audience than expected.

The employee is considering asking Copilot to summarize it.

### Security Concern

Copilot respects existing Microsoft 365 permissions.

If permissions are overly broad, users may be able to
reference information beyond the intended audience.

### Recommended Response

- Do not redistribute the information.
- Avoid using the document for unrelated purposes.
- Report the unexpected access through an appropriate process.
- Request an authorized permissions review.

### Related Lab

Lab 03: Data Access and Oversharing

---

## Scenario 2: Credentials in a Prompt

### Situation

A fictional IT employee wants help troubleshooting an
authentication error.

The employee considers pasting a configuration containing
an access token into Copilot.

### Security Concern

Authentication secrets should not be disclosed unnecessarily.

### Recommended Response

- Remove credentials and secrets.
- Replace sensitive values with placeholders.
- Describe the error without exposing authentication information.
- Follow appropriate credential-exposure procedures if a secret
  has already been disclosed.

---

## Scenario 3: Unverified AI-Generated Instructions

### Situation

Copilot generates a PowerShell command intended to resolve
a fictional system issue.

The command may modify configuration settings.

### Security Concern

AI-generated technical instructions may be incorrect,
incomplete, or inappropriate for the environment.

### Recommended Response

- Review the command before execution.
- Understand what settings it changes.
- Test safely where appropriate.
- Confirm authorization.
- Verify the outcome.

---

## Scenario 4: Confidential Financial Information

### Situation

A fictional accounting employee wants Copilot to summarize
a confidential financial report.

### Security Concern

The information may require additional protection.

### Recommended Response

- Confirm the AI service is approved for the information.
- Verify authorization for the intended use.
- Minimize unnecessary details.
- Review the generated output.
- Share results only with authorized recipients.

---

## Scenario 5: Unexpected Information in a Copilot Response

### Situation

A fictional user receives a Copilot response containing
information they did not expect to have access to.

### Security Concern

Unexpected information may indicate overly broad permissions
or another access-governance issue.

### Recommended Response

- Avoid redistributing the information.
- Stop the affected activity.
- Preserve appropriate details for authorized review.
- Report the concern through the established security process.

---

## Security Awareness Checklist

Before using Copilot:

- [ ] Am I using an approved AI service?
- [ ] Am I authorized to use this information?
- [ ] Does the prompt contain sensitive information?
- [ ] Can unnecessary details be removed?
- [ ] Does the task involve credentials or authentication secrets?
- [ ] Could the output expose information to an unintended audience?
- [ ] Have I verified important AI-generated information?
- [ ] Do I know how to report unexpected security concerns?

---

## Related Project Components

- `governance/ai-acceptable-use-policy.md`
- `governance/data-handling-standard.md`
- `governance/security-checklist.md`
- `labs/03-data-access-oversharing/README.md`

## Key Takeaway

Responsible Microsoft 365 Copilot adoption requires both
technical security controls and informed user behavior.

Users should understand how authorized access, data sensitivity,
human review, and security reporting contribute to secure AI use.
