param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('design-parameters', 'choose-support')]
    [string]$Contribution,
    [Parameter(Mandatory = $true)]
    [string]$MathlibDirectory,
    [string]$LakeExecutable = 'lake'
)

$ErrorActionPreference = 'Stop'
$auditDirectory = $PSScriptRoot
$moduleName = 'Mathlib.Combinatorics.Design.Parameters'
$auditName = 'DesignAudit.lean'
if ($Contribution -eq 'choose-support') {
    $moduleName = 'Mathlib.Data.Nat.Choose.Support'
    $auditName = 'ChooseAudit.lean'
}

Push-Location -LiteralPath $MathlibDirectory
try {
    & $LakeExecutable build $moduleName
    if ($LASTEXITCODE -ne 0) {
        throw "Build failed for $moduleName"
    }
    & $LakeExecutable env lean '-DwarningAsError=true' (Join-Path $auditDirectory $auditName)
    if ($LASTEXITCODE -ne 0) {
        throw "Statement, axiom or declaration-linter audit failed for $moduleName"
    }
    & $LakeExecutable exe mk_all --check
    if ($LASTEXITCODE -ne 0) {
        throw 'The generated import list differs from the checked-in version'
    }
    & $LakeExecutable exe lint-style $moduleName
    if ($LASTEXITCODE -ne 0) {
        throw "Style lint failed for $moduleName"
    }
    git diff --check
    if ($LASTEXITCODE -ne 0) {
        throw 'Whitespace check failed'
    }
}
finally {
    Pop-Location
}
