<#
.SYNOPSIS
    Performs a fictional SharePoint data oversharing assessment.

.DESCRIPTION
    This script is part of the M365 Copilot Security Lab.

    It analyzes fictional SharePoint file-sharing information
    to identify potential data exposure and oversharing risks.

    The assessment evaluates:

    1. Data classification
    2. Sharing scope
    3. External sharing
    4. Access level
    5. Potential oversharing conditions

    Each fictional file receives a lab-defined risk classification:

    - HIGH
    - MEDIUM
    - LOW
    - REVIEW

    The script generates findings, recommendations, summary
    statistics, and a CSV security report.

    IMPORTANT:

    This script uses fictional data only.

    It does NOT connect to:
    - Microsoft 365
    - Microsoft Graph
    - SharePoint Online
    - Microsoft Entra ID
    - Any production environment

    Risk classifications are educational examples and are
    not official Microsoft security assessments.

.NOTES
    Project: M365 Copilot Security Lab
    Lab: 03 - Data Access and Oversharing
    Author: Destiny Jones
    Environment: Fictional / Non-Production
#>


# ============================================================================
# 1. CONFIGURATION
# ============================================================================

# Determine the main project directory.
# The script is stored inside the scripts folder.

$ProjectRoot = Split-Path -Parent $PSScriptRoot

# Locate the fictional SharePoint permissions dataset.

$CsvPath = Join-Path `
    $ProjectRoot `
    "sample-data\fictional-sharepoint-permissions.csv"

# Define the report directory.

$ReportFolder = Join-Path `
    $ProjectRoot `
    "reports"

# Define the final report location.

$ReportPath = Join-Path `
    $ReportFolder `
    "oversharing-audit-report.csv"


# ============================================================================
# 2. DISPLAY LAB HEADER
# ============================================================================

Write-Host ""
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "           SHAREPOINT OVERSHARING SECURITY AUDIT" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "M365 Copilot Security Lab" -ForegroundColor White
Write-Host "Lab 03: Data Access and Oversharing" -ForegroundColor Yellow
Write-Host "Environment: Fictional / Non-Production" -ForegroundColor DarkGray

Write-Host ""
Write-Host "Starting fictional SharePoint permissions assessment..." -ForegroundColor Cyan
Write-Host ""


# ============================================================================
# 3. VERIFY INPUT FILE
# ============================================================================

# Test-Path checks whether the CSV exists before importing it.

if (-not (Test-Path -LiteralPath $CsvPath -PathType Leaf)) {

    Write-Host "ERROR: The permissions dataset was not found." -ForegroundColor Red
    Write-Host ""
    Write-Host "Expected location:"
    Write-Host $CsvPath
    Write-Host ""

    return
}

Write-Host "Dataset located successfully." -ForegroundColor Green


# ============================================================================
# 4. IMPORT FICTIONAL DATA
# ============================================================================

Write-Host ""
Write-Host "Importing fictional SharePoint permissions..." -ForegroundColor Cyan

try {

    $files = @(
        Import-Csv -LiteralPath $CsvPath -ErrorAction Stop
    )

}
catch {

    Write-Host "ERROR: Unable to import CSV." -ForegroundColor Red
    Write-Host $_.Exception.Message

    return
}

if ($files.Count -eq 0) {

    Write-Host "ERROR: The CSV contains no file records." -ForegroundColor Red

    return
}

Write-Host "Dataset imported successfully." -ForegroundColor Green
Write-Host "Files loaded: $($files.Count)"
Write-Host ""


# ============================================================================
# 5. VALIDATE REQUIRED COLUMNS
# ============================================================================

# Define the columns required by this lab.

$RequiredColumns = @(
    "FileName",
    "Department",
    "DataClassification",
    "SharingScope",
    "ExternalSharing",
    "AccessLevel"
)

# Read the column names from the imported CSV.

$ActualColumns = @(
    $files[0].PSObject.Properties.Name
)

# Identify missing columns.

$MissingColumns = @(
    $RequiredColumns | Where-Object {
        $_ -notin $ActualColumns
    }
)

if ($MissingColumns.Count -gt 0) {

    Write-Host "ERROR: Required columns are missing." -ForegroundColor Red

    foreach ($column in $MissingColumns) {

        Write-Host "Missing: $column" -ForegroundColor Red

    }

    return
}

Write-Host "Required CSV columns validated." -ForegroundColor Green


# ============================================================================
# 6. VALIDATE DATA VALUES
# ============================================================================

# Validate every row before assessing security risks.
#
# This prevents missing or unexpected values from being
# incorrectly classified as safe.

$ValidClassifications = @(
    "Public",
    "Internal",
    "Confidential",
    "Restricted"
)

$ValidSharingScopes = @(
    "SpecificPeople",
    "Organization",
    "ExternalGuests",
    "Anyone"
)

$ValidAccessLevels = @(
    "Read",
    "Edit"
)

$DataErrors = @()

for ($i = 0; $i -lt $files.Count; $i++) {

    $file = $files[$i]

    # Add 2 because the CSV has a header row.

    $CsvRow = $i + 2

    # Check required fields for empty values.

    foreach ($column in $RequiredColumns) {

        if ([string]::IsNullOrWhiteSpace($file.$column)) {

            $DataErrors += "Row $CsvRow : Empty value in $column"

        }

    }

    # Validate classification.

    if ($file.DataClassification -notin $ValidClassifications) {

        $DataErrors += "Row $CsvRow : Invalid DataClassification"

    }

    # Validate sharing scope.

    if ($file.SharingScope -notin $ValidSharingScopes) {

        $DataErrors += "Row $CsvRow : Invalid SharingScope"

    }

    # Validate access level.

    if ($file.AccessLevel -notin $ValidAccessLevels) {

        $DataErrors += "Row $CsvRow : Invalid AccessLevel"

    }

    # Validate external sharing value.

    if ($file.ExternalSharing -notin @("True", "False")) {

        $DataErrors += "Row $CsvRow : ExternalSharing must be True or False"

    }

}

if ($DataErrors.Count -gt 0) {

    Write-Host ""
    Write-Host "ERROR: Dataset validation failed." -ForegroundColor Red

    foreach ($errorMessage in $DataErrors) {

        Write-Host $errorMessage -ForegroundColor Yellow

    }

    Write-Host ""
    Write-Host "Correct the CSV before running the assessment."

    return
}

Write-Host "Dataset values validated successfully." -ForegroundColor Green
Write-Host ""


# ============================================================================
# 7. DEFINE LAB RISK ASSESSMENT
# ============================================================================

# This function evaluates one fictional file.
#
# It returns:
# - Risk level
# - Finding
# - Recommendation
#
# These are simplified educational rules.
# They do not represent Microsoft risk scoring.

function Get-LabOversharingAssessment {

    param (

        [Parameter(Mandatory = $true)]
        [string]$Classification,

        [Parameter(Mandatory = $true)]
        [string]$SharingScope,

        [Parameter(Mandatory = $true)]
        [bool]$ExternalSharing,

        [Parameter(Mandatory = $true)]
        [string]$AccessLevel

    )

    $RiskLevel = "LOW"

    $Finding = "No elevated risk identified by the lab rules."

    $Recommendation = "Maintain appropriate access reviews."


    # ------------------------------------------------------------------------
    # HIGH RISK CONDITIONS
    # ------------------------------------------------------------------------

    # Restricted data shared broadly is considered HIGH risk.

    if (
        $Classification -eq "Restricted" -and
        $SharingScope -ne "SpecificPeople"
    ) {

        $RiskLevel = "HIGH"

        $Finding = "Restricted information has broad or external sharing."

        $Recommendation = "Review permissions and restrict access to authorized users."

    }

    # Confidential information with organization-wide access.

    elseif (
        $Classification -eq "Confidential" -and
        $SharingScope -eq "Organization"
    ) {

        $RiskLevel = "HIGH"

        $Finding = "Confidential information has organization-wide access."

        $Recommendation = "Review whether organization-wide access is necessary."

    }

    # Restricted data with external sharing enabled.

    elseif (
        $Classification -eq "Restricted" -and
        $ExternalSharing -eq $true
    ) {

        $RiskLevel = "HIGH"

        $Finding = "Restricted information has external sharing enabled."

        $Recommendation = "Review external access and remove unnecessary permissions."

    }


    # ------------------------------------------------------------------------
    # REVIEW CONDITIONS
    # ------------------------------------------------------------------------

    # Conflicting sharing information requires manual review.

    elseif (
        $SharingScope -eq "Anyone" -and
        $ExternalSharing -eq $false
    ) {

        $RiskLevel = "REVIEW"

        $Finding = "Sharing scope and external sharing values are inconsistent."

        $Recommendation = "Verify the fictional sharing configuration."

    }

    elseif (
        $SharingScope -eq "ExternalGuests" -and
        $ExternalSharing -eq $false
    ) {

        $RiskLevel = "REVIEW"

        $Finding = "External guest access is listed but external sharing is disabled."

        $Recommendation = "Verify whether external access is intended."

    }


    # ------------------------------------------------------------------------
    # MEDIUM RISK CONDITIONS
    # ------------------------------------------------------------------------

    elseif (
        $Classification -eq "Confidential" -and
        $ExternalSharing -eq $true
    ) {

        $RiskLevel = "MEDIUM"

        $Finding = "Confidential information is accessible externally."

        $Recommendation = "Confirm business justification and authorized recipients."

    }

    elseif (
        $Classification -eq "Internal" -and
        $ExternalSharing -eq $true
    ) {

        $RiskLevel = "MEDIUM"

        $Finding = "Internal information has external sharing enabled."

        $Recommendation = "Review external sharing requirements."

    }

    elseif (
        $Classification -eq "Internal" -and
        $SharingScope -eq "Anyone"
    ) {

        $RiskLevel = "MEDIUM"

        $Finding = "Internal information has an unrestricted sharing scope."

        $Recommendation = "Review whether a more restrictive sharing scope is appropriate."

    }

    elseif (
        $Classification -eq "Internal" -and
        $SharingScope -eq "Organization" -and
        $AccessLevel -eq "Edit"
    ) {

        $RiskLevel = "MEDIUM"

        $Finding = "Internal information has organization-wide editing access."

        $Recommendation = "Review whether editing access is necessary."

    }


    # ------------------------------------------------------------------------
    # RETURN ASSESSMENT RESULT
    # ------------------------------------------------------------------------

    return [PSCustomObject]@{

        RiskLevel      = $RiskLevel
        Finding        = $Finding
        Recommendation = $Recommendation

    }

}


# ============================================================================
# 8. ANALYZE FICTIONAL FILES
# ============================================================================

Write-Host "Evaluating fictional file-sharing configurations..." -ForegroundColor Cyan
Write-Host ""

$AuditResults = @(

    foreach ($file in $files) {

        # Convert the CSV string into a Boolean value.

        $IsExternal = $file.ExternalSharing -eq "True"

        # Run the assessment function.

        $Assessment = Get-LabOversharingAssessment `
            -Classification $file.DataClassification `
            -SharingScope $file.SharingScope `
            -ExternalSharing $IsExternal `
            -AccessLevel $file.AccessLevel

        # Create the final report record.

        [PSCustomObject]@{

            FileName           = $file.FileName
            Department         = $file.Department
            DataClassification = $file.DataClassification
            SharingScope       = $file.SharingScope
            ExternalSharing    = $file.ExternalSharing
            AccessLevel        = $file.AccessLevel
            RiskLevel          = $Assessment.RiskLevel
            Finding            = $Assessment.Finding
            Recommendation     = $Assessment.Recommendation

        }

    }

)

Write-Host "File assessment completed." -ForegroundColor Green
Write-Host ""


# ============================================================================
# 9. CALCULATE SECURITY SUMMARY
# ============================================================================

$TotalFiles = $AuditResults.Count

$HighRisk = @(
    $AuditResults | Where-Object {
        $_.RiskLevel -eq "HIGH"
    }
)

$MediumRisk = @(
    $AuditResults | Where-Object {
        $_.RiskLevel -eq "MEDIUM"
    }
)

$LowRisk = @(
    $AuditResults | Where-Object {
        $_.RiskLevel -eq "LOW"
    }
)

$ReviewRisk = @(
    $AuditResults | Where-Object {
        $_.RiskLevel -eq "REVIEW"
    }
)

$HighCount = $HighRisk.Count
$MediumCount = $MediumRisk.Count
$LowCount = $LowRisk.Count
$ReviewCount = $ReviewRisk.Count


# ============================================================================
# 10. CALCULATE RISK PERCENTAGES
# ============================================================================

# Percentages show how the fictional findings are distributed.

$HighPercentage = "{0:N2}" -f (($HighCount / $TotalFiles) * 100)

$MediumPercentage = "{0:N2}" -f (($MediumCount / $TotalFiles) * 100)

$LowPercentage = "{0:N2}" -f (($LowCount / $TotalFiles) * 100)

$ReviewPercentage = "{0:N2}" -f (($ReviewCount / $TotalFiles) * 100)


# ============================================================================
# 11. DISPLAY SECURITY SUMMARY
# ============================================================================

Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "                    SECURITY SUMMARY" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Total fictional files: $TotalFiles"
Write-Host ""

Write-Host "HIGH:    $HighCount ($HighPercentage%)" -ForegroundColor Red

Write-Host "MEDIUM:  $MediumCount ($MediumPercentage%)" -ForegroundColor Yellow

Write-Host "LOW:     $LowCount ($LowPercentage%)" -ForegroundColor Green

Write-Host "REVIEW:  $ReviewCount ($ReviewPercentage%)" -ForegroundColor Magenta

Write-Host ""


# ============================================================================
# 12. DISPLAY HIGH-RISK FINDINGS
# ============================================================================

Write-Host "------------------------------------------------------------"
Write-Host "HIGH-RISK FILES" -ForegroundColor Red
Write-Host "------------------------------------------------------------"
Write-Host ""

if ($HighCount -gt 0) {

    $HighRisk |
        Select-Object FileName, Department, Finding |
        Format-Table -AutoSize -Wrap

}
else {

    Write-Host "No HIGH-risk findings identified." -ForegroundColor Green

}


# ============================================================================
# 13. DISPLAY MEDIUM-RISK FINDINGS
# ============================================================================

Write-Host ""
Write-Host "------------------------------------------------------------"
Write-Host "MEDIUM-RISK FILES" -ForegroundColor Yellow
Write-Host "------------------------------------------------------------"
Write-Host ""

if ($MediumCount -gt 0) {

    $MediumRisk |
        Select-Object FileName, Department, Finding |
        Format-Table -AutoSize -Wrap

}
else {

    Write-Host "No MEDIUM-risk findings identified." -ForegroundColor Green

}


# ============================================================================
# 14. DISPLAY ITEMS REQUIRING REVIEW
# ============================================================================

Write-Host ""
Write-Host "------------------------------------------------------------"
Write-Host "ITEMS REQUIRING REVIEW" -ForegroundColor Magenta
Write-Host "------------------------------------------------------------"
Write-Host ""

if ($ReviewCount -gt 0) {

    $ReviewRisk |
        Select-Object FileName, Finding, Recommendation |
        Format-Table -AutoSize -Wrap

}
else {

    Write-Host "No configuration inconsistencies identified." -ForegroundColor Green

}


# ============================================================================
# 15. DEPARTMENT RISK SUMMARY
# ============================================================================

Write-Host ""
Write-Host "------------------------------------------------------------"
Write-Host "RISK SUMMARY BY DEPARTMENT" -ForegroundColor Cyan
Write-Host "------------------------------------------------------------"
Write-Host ""

$Departments = $AuditResults |
    Group-Object Department |
    Sort-Object Name

foreach ($department in $Departments) {

    $DepartmentHigh = @(
        $department.Group | Where-Object {
            $_.RiskLevel -eq "HIGH"
        }
    ).Count

    $DepartmentMedium = @(
        $department.Group | Where-Object {
            $_.RiskLevel -eq "MEDIUM"
        }
    ).Count

    $DepartmentLow = @(
        $department.Group | Where-Object {
            $_.RiskLevel -eq "LOW"
        }
    ).Count

    $DepartmentReview = @(
        $department.Group | Where-Object {
            $_.RiskLevel -eq "REVIEW"
        }
    ).Count

    Write-Host $department.Name -ForegroundColor White

    Write-Host "  Total Files: $($department.Count)"
    Write-Host "  HIGH:        $DepartmentHigh"
    Write-Host "  MEDIUM:      $DepartmentMedium"
    Write-Host "  LOW:         $DepartmentLow"
    Write-Host "  REVIEW:      $DepartmentReview"

    Write-Host ""

}


# ============================================================================
# 16. CREATE REPORT DIRECTORY
# ============================================================================

# Create the reports folder if it does not exist.

try {

    if (-not (Test-Path -LiteralPath $ReportFolder -PathType Container)) {

        New-Item `
            -ItemType Directory `
            -Path $ReportFolder `
            -Force `
            -ErrorAction Stop |
            Out-Null

        Write-Host "Reports directory created." -ForegroundColor Green

    }

}
catch {

    Write-Host "ERROR: Unable to create reports directory." -ForegroundColor Red
    Write-Host $_.Exception.Message

    return
}


# ============================================================================
# 17. EXPORT AND VERIFY SECURITY REPORT
# ============================================================================

Write-Host ""
Write-Host "Creating oversharing audit report..." -ForegroundColor Cyan

try {

    $AuditResults |
        Export-Csv `
            -LiteralPath $ReportPath `
            -NoTypeInformation `
            -Encoding UTF8 `
            -Force `
            -ErrorAction Stop

    # Confirm that the report exists.

    if (-not (Test-Path -LiteralPath $ReportPath -PathType Leaf)) {

        throw "The report file could not be verified."

    }

    # Confirm the exported report contains the expected records.

    $ExportedRecords = @(
        Import-Csv -LiteralPath $ReportPath -ErrorAction Stop
    )

    if ($ExportedRecords.Count -ne $TotalFiles) {

        throw "Exported record count does not match the assessment."

    }

    Write-Host ""
    Write-Host "Report successfully created and verified." -ForegroundColor Green
    Write-Host ""
    Write-Host "Report location:" -ForegroundColor Cyan
    Write-Host $ReportPath

}
catch {

    Write-Host ""
    Write-Host "ERROR: Report generation failed." -ForegroundColor Red
    Write-Host $_.Exception.Message

    return
}


# ============================================================================
# 18. DISPLAY COMPLETION SUMMARY
# ============================================================================

Write-Host ""
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "                 LAB 03 COMPLETE" -ForegroundColor Green
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Files assessed: $TotalFiles"
Write-Host "HIGH findings: $HighCount"
Write-Host "MEDIUM findings: $MediumCount"
Write-Host "LOW findings: $LowCount"
Write-Host "REVIEW findings: $ReviewCount"

Write-Host ""
Write-Host "Generated report:" -ForegroundColor Cyan
Write-Host $ReportPath

Write-Host ""
Write-Host "IMPORTANT:" -ForegroundColor Yellow
Write-Host "All findings are based on fictional data."
Write-Host "Risk classifications are educational lab examples."
Write-Host "This is not an official Microsoft security assessment."

Write-Host ""
Write-Host "Lab 03 completed successfully." -ForegroundColor Green
Write-Host ""