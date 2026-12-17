$Package = Join-Path $PSScriptRoot "Claude.msix"

Add-AppxProvisionedPackage `
    -Online `
    -PackagePath $Package `
    -SkipLicense `
    -Regions "all"
