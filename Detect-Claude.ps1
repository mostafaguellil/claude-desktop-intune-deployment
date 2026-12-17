$Claude = Get-AppxProvisionedPackage -Online |
    Where-Object { $_.DisplayName -like "*Claude*" }

if ($Claude) {
    Write-Output "Claude Desktop is installed"
    exit 0
}

exit 1
