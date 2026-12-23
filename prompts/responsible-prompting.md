# Responsible Prompting Examples

## Overview

This document demonstrates responsible prompting practices
using fictional Microsoft 365 scenarios.

The examples focus on data minimization, clear instructions,
human review, and information protection.

---

## Example 1: Data Minimization

### Less Appropriate Approach

Providing an entire confidential employee dataset when
only general onboarding guidance is needed.

### Improved Approach

> Create a general employee onboarding checklist for a
> fictional organization.
>
> Include IT setup, orientation, training, and first-week
> activities.
>
> Do not assume organization-specific procedures.

### Security Principle

Provide only the information necessary for the task.

---

## Example 2: Protecting Credentials

### Less Appropriate Approach

Including passwords, access tokens, or API keys in a
troubleshooting prompt.

### Improved Approach

> Explain how to troubleshoot an authentication failure
> using a fictional configuration.
>
> Use placeholder values for credentials and identifiers.
>
> Do not request or display actual authentication secrets.

### Security Principle

Authentication secrets should not be entered into AI prompts.

---

## Example 3: Verifying AI Output

### Less Appropriate Approach

Accepting an AI-generated financial calculation without review.

### Improved Approach

> Analyze the fictional figures provided.
>
> Show the calculations used to determine percentage changes.
>
> Identify missing information and avoid unsupported conclusions.
>
> Present results in a format suitable for independent verification.

### Security Principle

AI-generated calculations and factual claims require validation.

---

## Example 4: Handling Uncertainty

### Less Appropriate Approach

Asking Copilot to assume missing details in an official procedure.

### Improved Approach

> Create a draft procedure using only the fictional
> information provided.
>
> Clearly identify missing prerequisites, responsibilities,
> or approval requirements.
>
> Do not invent organizational policies or technical settings.

### Security Principle

Uncertainty should be acknowledged rather than hidden.

---

## Example 5: Technical Safety

### Less Appropriate Approach

Executing AI-generated administrative commands without review.

### Improved Approach

> Review the following fictional PowerShell script.
>
> Explain what each command does and identify any commands
> that could modify system settings, permissions, or data.
>
> Recommend safe validation steps before execution.

### Security Principle

AI-generated technical instructions should be reviewed and
tested before use.

---

## Responsible Prompting Checklist

Before submitting a prompt:

- [ ] Confirm the AI service is approved for the intended use.
- [ ] Verify that the information is authorized for use.
- [ ] Remove unnecessary sensitive information.
- [ ] Exclude credentials and authentication secrets.
- [ ] Provide clear instructions and relevant context.
- [ ] Ask Copilot to identify missing information.
- [ ] Verify generated facts, calculations, and recommendations.
- [ ] Review generated content before sharing or implementation.

## Key Takeaway

Responsible prompting combines clear instructions with
data protection, appropriate authorization, and human judgment.
