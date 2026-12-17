# Verify Claude Desktop Deployment

Monitor installation status, review detection and investigate failed deployments in Microsoft Intune.

## Prerequisites

- Claude Desktop Win32 application created in Intune.
- Required assignment applied to the intended device group.
- Access to Intune and an authorized Windows test device.

## Procedure

1. In Intune, go to **Apps > Windows > Claude Desktop**.
2. Open **Device install status**.
3. Review Installed, Not installed, Failed, Pending and Not applicable devices.
4. For a failed installation, open the device record and record the error code.
5. On the device, inspect the Intune Management Extension logs.
6. Trigger a sync from Company Portal or the device record when necessary.

## Observed result

| Status | Devices |
| --- | ---: |
| Total targeted | 58 |
| Installed | 56 |
| Not installed | 0 |
| Failed | 0 |
| Pending | 0 |
| Not applicable | 2 |

<img width="800" alt="Claude Desktop application overview with 58 targeted devices" src="images/intune-install-status.png">
<br>
<sub><strong>Figure 1.</strong> Claude Desktop installation status in Microsoft Intune.</sub>

The reference report records this point-in-time result; it may change as devices synchronize. The two not-applicable devices are not identified in the guide, and their cause should be investigated rather than assumed.

## Troubleshooting

- Logs directory: `C:\ProgramData\Microsoft\IntuneManagementExtension\Logs`.
- Main log: `IntuneManagementExtension.log`.
- Confirm that device architecture and operating system meet the configured requirements.
- Verify the provisioned package with `Get-AppxProvisionedPackage -Online` and review the detection script's match.
- Trigger a new sync and monitor the result.
- Validate that a test user can launch the application; Intune provisioning detection alone does not establish user sign-in or licensing.

## Deployment checklist

- [ ] Download the official x64 MSIX.
- [ ] Place `Install-Claude.ps1` in the source folder.
- [ ] Generate `Install-Claude.intunewin`.
- [ ] Create a Windows Win32 application in Intune.
- [ ] Configure commands to run in the system context.
- [ ] Limit deployment to x64 and Windows 10 22H2 or later (reference requirements).
- [ ] Upload `Detect-Claude.ps1` separately.
- [ ] Test with a pilot group before assigning All devices.
- [ ] Monitor installation status and investigate errors.
