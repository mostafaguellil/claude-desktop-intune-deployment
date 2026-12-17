# Deploying Claude Desktop with Microsoft Intune

An operational project for packaging and deploying Claude Desktop for Windows x64 as a required Win32 application in Microsoft Intune. The installation runs in the system context and provisions the application at device level.

## Project contents

- `Install-Claude.ps1`: provisions the Claude Desktop MSIX package.
- `Detect-Claude.ps1`: detects the provisioned package for Intune.
- `prepare-win32-package.md`: source preparation and Win32 packaging procedure.
- `deploy-into-intune.md`: application creation, program configuration, requirements, detection and assignment.
- `verify-deployment.md`: installation status, troubleshooting and deployment checklist.
- `images/`: original deployment screenshots.

## Quick start

1. Download the official Claude Desktop x64 MSIX from Anthropic and rename it `Claude.msix`.
2. Place the MSIX and `Install-Claude.ps1` in the same source folder.
3. Generate `Install-Claude.intunewin` using the [Win32 packaging procedure](prepare-win32-package.md).
4. Create a Windows app (Win32) in Intune and follow the [deployment procedure](deploy-into-intune.md).
5. Upload `Detect-Claude.ps1` separately as the custom detection script.
6. Test with a pilot group before assigning the application as Required to All devices.
7. Follow the [verification procedure](verify-deployment.md) to monitor installation status.

## How the scripts work

The installation script uses `Add-AppxProvisionedPackage` to provision the MSIX at device level. The detection script queries online provisioned packages and returns exit code 0 with output when a matching Claude package exists, or exit code 1 otherwise.

The vendor MSIX, Microsoft Win32 Content Prep Tool and generated `.intunewin` package are not distributed in this repository. Obtain the official binaries separately.

## Deployment result

The October 12, 2026 project guide records 58 targeted devices: 56 installed, 0 not installed, 0 failed, 0 pending and 2 not applicable. This is a point-in-time result, not a live report.

<img width="800" alt="Intune Claude Desktop overview showing 56 installed devices and two not applicable" src="images/intune-install-status.png">
<br>
<sub><strong>Figure 1.</strong> Observed installation status in Microsoft Intune.</sub>

## Scope and limitations

This method installs the application only. It does not provide a paid Claude license, organization-managed accounts, single sign-on or Microsoft 365 integration. Users sign in with their individual Claude accounts.

## Security and validation

- Use official software packages and authorized Intune administration access.
- Verify x64 architecture and the supported Windows version before deployment.
- Pilot the deployment before a broad assignment and review the organization's AI data-handling policy before users sign in.
- The reference detection and uninstall commands use a wildcard package match; confirm that it identifies only the intended package before reuse. Provisioning detection does not prove that the app is registered for every user.

## Author

Mostafa GUELLIL
