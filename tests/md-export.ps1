# Tests md-export: before this version is installed, while it is, or once it is removed.
param([Parameter(Mandatory)][ValidateSet("before", "installed", "removed")][string]$When)
$ErrorActionPreference = "Stop"
$config = "$env:ProgramFiles\md-export\md-export.yaml"

switch ($When) {
    "before" {
        New-Item (Split-Path $config) -ItemType Directory -Force | Out-Null
        Set-Content $config "version: 1"
    }
    "installed" {
        $version = (Get-Content "$PSScriptRoot\..\bucket\md-export.json" | ConvertFrom-Json).version
        if ((md-export --version) -ne "md-export $version") { throw "another version" }

        $folder = New-Item (Join-Path ([IO.Path]::GetTempPath()) (New-Guid)) -ItemType Directory
        Set-Content "$folder\page.md" "# Page`n`n``````mermaid`ngraph LR; a --> b`n``````"
        md-export convert "$folder\page.md" --output "$folder\page.pdf"
        if ($LASTEXITCODE) { throw "failed" }
        if ((Get-Content "$folder\page.pdf" -TotalCount 1) -notlike "%PDF-*") { throw "not a PDF" }

        # Its name before 2.0 was `update`.
        md-export $(if ($version -like "1.*") { "update" } else { "upgrade" }) --check
        if ($LASTEXITCODE) { throw "failed to look for a newer version" }
    }
    "removed" {
        if (Get-Command md-export -ErrorAction Ignore) { throw "still there" }
        Get-Content $config # which stays
    }
}
