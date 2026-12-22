# Lab 03: Data Access and Oversharing Assessment

## Overview

This lab demonstrates how PowerShell can be used to identify potential data oversharing risks using fictional SharePoint file-sharing information.

The assessment evaluates information sensitivity, sharing scope, external access, and permission levels to identify configurations that may require security review.

The purpose is to explore how excessive access permissions can affect the security of information available through Microsoft 365 Copilot.

> **Lab Disclaimer**
>
> This is an independent educational exercise using fictional data.
> No production Microsoft 365 tenant, SharePoint environment, employer information, or real organizational data is accessed.
>
> Risk classifications are lab-defined and do not represent official Microsoft security findings.

---

## 1. Objective

The objectives of this lab are to:

1. Analyze fictional SharePoint file-sharing configurations.
2. Identify potentially excessive permissions.
3. Evaluate information sensitivity alongside access scope.
4. Detect potential external-sharing risks.
5. Identify inconsistent sharing configurations.
6. Generate risk classifications and security findings.
7. Provide recommendations for reviewing permissions.
8. Produce an automated CSV security report.

---

## 2. Security Scenario

A fictional organization is preparing to expand Microsoft 365 Copilot adoption.

Before broader deployment, the IT security team wants to identify files that may be accessible to more users than intended.

Example scenarios include:

- Confidential files shared organization-wide.
- Restricted information with broad access.
- Internal documents shared externally.
- Files granting unnecessary editing permissions.
- Inconsistent sharing configurations.

The lab simulates how these conditions could be identified through an automated security review.

---

## 3. Connection to Microsoft 365 Copilot

Microsoft 365 Copilot operates within existing Microsoft 365 permissions and access controls.

Copilot does not automatically grant users access to information they are not authorized to access.

However, overly broad permissions may allow users to access information beyond the intended audience.

When information is accessible to a user, it may also be available for Copilot to reference, depending on the relevant Microsoft 365 experience and applicable protections.

This makes permissions management, data classification, and oversharing reviews important considerations when preparing an organization for Copilot.

The goal of this lab is to demonstrate the security reasoning behind identifying potentially excessive access.

---

## 4. Lab Environment

The lab uses fictional SharePoint file-sharing information stored in a CSV file.

No Microsoft Graph connection or production SharePoint access is required.

### Repository Components

**Input dataset:**

`sample-data/fictional-sharepoint-permissions.csv`

**PowerShell script:**

`scripts/Test-DataOversharing.ps1`

**Generated report:**

`reports/oversharing-audit-report.csv`

The dataset is processed locally using PowerShell.

---

## 5. Dataset Structure

The fictional dataset contains six fields:

| Field | Description |
|---|---|
| `FileName` | Fictional file name |
| `Department` | Fictional department associated with the file |
| `DataClassification` | Public, Internal, Confidential, or Restricted |
| `SharingScope` | SpecificPeople, Organization, ExternalGuests, or Anyone |
| `ExternalSharing` | True or False |
| `AccessLevel` | Read or Edit |

### Example Dataset

```csv
FileName,Department,DataClassification,SharingScope,ExternalSharing,AccessLevel
Employee-Handbook.docx,HR,Internal,Organization,False,Read
Compensation-Planning.xlsx,HR,Confidential,Organization,False,Edit
Quarterly-Budget.xlsx,Accounting,Confidential,SpecificPeople,False,Read
Product-Catalog.pdf,Operations,Public,Anyone,True,Read
Employee-Records.xlsx,HR,Restricted,SpecificPeople,False,Edit
```

All file names and configurations are fictional.

---

## 6. Risk Assessment Methodology

The PowerShell script evaluates each fictional file against a set of predefined lab rules.

The assessment uses four classifications:

### HIGH

Indicates a potentially significant data-exposure concern.

Example conditions include:

- Restricted information shared broadly.
- Confidential information with organization-wide access.
- Restricted information with external sharing enabled.

**Recommended action:** Prioritize review of file permissions, intended audiences, and access requirements.

### MEDIUM

Indicates a sharing configuration that may require additional review.

Example conditions include:

- Internal information shared externally.
- Confidential information accessible to external guests.
- Internal documents with broad editing permissions.

**Recommended action:** Confirm whether access is appropriate and necessary.

### LOW

Indicates that no elevated risk was identified by the specific rules used in this lab.

A LOW classification does not guarantee that the file is secure.

**Recommended action:** Maintain appropriate access governance and periodic reviews.

### REVIEW

Indicates an inconsistency in the fictional sharing configuration.

Examples include:

- An Anyone sharing scope with external sharing marked False.
- ExternalGuests sharing scope with external sharing marked False.

**Recommended action:** Verify the configuration before making a final assessment.

---

## 7. PowerShell Assessment Workflow

```text
Fictional SharePoint Permissions
              |
              v
         Import CSV
              |
              v
      Validate Dataset
              |
              v
   Evaluate Sharing Settings
              |
              v
    Apply Lab Risk Rules
              |
              v
   Generate Security Findings
              |
              v
   Generate Recommendations
              |
              v
    Calculate Risk Summary
              |
              v
       Export CSV Report
              |
              v
       Verify Report
```

---

## 8. Script Functionality

The PowerShell script performs the following operations:

1. Determines the project root using `$PSScriptRoot`.
2. Locates the fictional permissions dataset.
3. Validates that the CSV exists.
4. Imports fictional file records.
5. Verifies required columns.
6. Validates supported data values.
7. Evaluates each file using a risk-assessment function.
8. Generates findings and recommendations.
9. Assigns a lab-defined risk level.
10. Calculates overall risk statistics.
11. Groups results by department.
12. Displays high-risk and medium-risk findings.
13. Identifies records requiring configuration review.
14. Creates the reports directory when necessary.
15. Exports the audit results to CSV.
16. Verifies that the generated report contains the expected number of records.

---

## 9. Generated Security Report

The script produces:

`reports/oversharing-audit-report.csv`

### Report Fields

| Field | Purpose |
|---|---|
| `FileName` | Identifies the fictional file |
| `Department` | Identifies the fictional department |
| `DataClassification` | Indicates information sensitivity |
| `SharingScope` | Describes the sharing audience |
| `ExternalSharing` | Indicates whether external sharing is enabled |
| `AccessLevel` | Identifies Read or Edit access |
| `RiskLevel` | Lab-defined risk classification |
| `Finding` | Explains the identified condition |
| `Recommendation` | Suggests a security review action |

### Example Finding

```text
File: Compensation-Planning.xlsx
Department: HR
Classification: Confidential
Sharing Scope: Organization
External Sharing: False
Access Level: Edit

Risk Level: HIGH

Finding:
Confidential information has organization-wide access.

Recommendation:
Review whether organization-wide access is necessary.
```

This example illustrates how the assessment converts fictional sharing information into a structured security finding.

---

## 10. Running the Lab

### Requirements

- Windows PowerShell or PowerShell 7
- The fictional CSV dataset
- The Lab 03 PowerShell script

No Microsoft 365 administrator permissions are required.

### Execution

From the repository root, run:

```powershell
.\scripts\Test-DataOversharing.ps1
```

The script uses its own location to identify the project directory.

After successful execution, the script displays:

```text
Report successfully created and verified.

LAB 03 COMPLETE
```

The generated CSV report is saved in the repository's `reports` directory.

---

## 11. PowerShell Concepts Practiced

This lab builds on concepts introduced in Labs 01 and 02.

### Data Processing

- `Import-Csv`
- `Export-Csv`
- `Where-Object`
- `Group-Object`
- `Select-Object`
- `Sort-Object`

### Scripting Logic

- Variables
- Arrays
- Functions
- Parameters
- Conditional statements
- Comparison operators
- `foreach` loops
- `for` loops
- Custom PowerShell objects

### Error Handling

- `Test-Path`
- `try` and `catch`
- Input validation
- File verification
- Report record-count verification

### Reporting

- Risk classification
- Finding generation
- Recommendations
- Summary statistics
- Department-level analysis
- Automated CSV reporting

---

## 12. Connection to Previous Labs

### Lab 01: Identity Security Foundation

Lab 01 focused on analyzing fictional MFA information.

**Security question:**

Are the fictional user accounts configured with MFA?

### Lab 02: Copilot Security Readiness

Lab 02 expanded the assessment to multiple fictional readiness criteria.

**Security question:**

Do fictional users satisfy the lab's identity, access, training, and security-review requirements?

### Lab 03: Data Access and Oversharing

Lab 03 shifts the focus from user readiness to information access.

**Security question:**

Could fictional file-sharing configurations expose information to an unnecessarily broad audience?

Together, these labs explore identity security, governance readiness, and data access as complementary aspects of secure Microsoft 365 Copilot adoption.

---

## 13. Limitations

This lab uses a simplified permissions model.

It does not evaluate:

- Actual SharePoint permissions
- Microsoft 365 group membership
- Nested group permissions
- Inherited permissions
- Actual sharing-link configuration
- Sensitivity-label enforcement
- Microsoft Purview policies
- Data loss prevention
- Conditional Access
- Microsoft Graph permissions
- Actual Copilot data access

The assessment cannot determine whether a real file is accessible to a particular user or whether Copilot would reference it.

Risk levels are educational classifications based on predefined conditions.

---

## 14. Security and Privacy

This lab follows the project's fictional-data requirements.

- No real employee information is used.
- No employer information is included.
- No production tenant is accessed.
- No credentials or authentication secrets are stored.
- No real SharePoint files are analyzed.
- No organizational permissions are modified.

All examples are created for independent educational use.

---

## 15. Key Takeaways

This lab demonstrates how PowerShell can support a repeatable approach to identifying potential data-access concerns.

Key concepts include:

- Evaluating sensitivity and permissions together.
- Identifying potentially excessive access.
- Recognizing external-sharing risks.
- Applying consistent assessment rules.
- Explaining security findings.
- Generating review recommendations.
- Automating structured reporting.

The lab also reinforces an important Microsoft 365 Copilot security principle:

**Secure AI adoption depends partly on the security and governance of the information users can already access.**

---

## 16. Future Improvements

Potential future enhancements include:

- More detailed sharing-permission scenarios
- Additional information-classification rules
- Configurable risk-assessment criteria
- Permission inheritance simulation
- Group membership analysis
- More advanced reporting
- Microsoft Graph PowerShell experimentation in an authorized lab tenant
- Microsoft Purview security concepts

These enhancements would build on the current fictional assessment without requiring employer information.

---

## Disclaimer

This lab is an independent educational exercise.

All data, configurations, security scenarios, and findings are fictional.

The assessment does not represent an official Microsoft security score, compliance determination, or production permissions audit.

Organizations should assess their own Microsoft 365 environments using appropriate security tools, access controls, governance processes, and authorized administrative procedures.
