# Deploy Claude Desktop into Microsoft Intune

Create a required Win32 application that provisions Claude Desktop in the system context.

## Prerequisites

- `Install-Claude.intunewin` created using the [packaging procedure](prepare-win32-package.md).
- Administrative access to the Intune admin center.
- [Detect-Claude.ps1](Detect-Claude.ps1) available separately.
- Pilot device group for initial testing.

## Procedure

### Step 1 – Create the application

1. In the Intune admin center, go to **Apps > Windows > Create**.
2. Select **Windows app (Win32)**.
3. Select `Install-Claude.intunewin` from the Output folder and confirm the upload.

<img width="800" alt="Intune app package selection with Install-Claude.intunewin" src="images/intune-package-upload.png">
<br>
<sub><strong>Figure 1.</strong> Selecting the Win32 application package.</sub>

4. Enter the application information:

| Field | Value |
| --- | --- |
| Name | Claude Desktop |
| Description | Claude AI desktop application for Windows. Users sign in with their own Claude account. |
| Publisher | Anthropic |
| Category | Productivity |
| Featured application | No |
| Information URL | https://claude.ai/download |
| Privacy URL | https://www.anthropic.com/legal/privacy |
| Developer | Anthropic |
| Owner | Mostafa GUELLIL |
| Notes | Deployed using Microsoft Intune. No Claude license included. |

### Step 2 – Configure the program

**Install command**

```powershell
powershell.exe -ExecutionPolicy Bypass -File .\Install-Claude.ps1
```

**Uninstall command (reference configuration)**

```powershell
powershell.exe -ExecutionPolicy Bypass -Command "Get-AppxProvisionedPackage -Online | Where-Object {$_.DisplayName -like '*Claude*'} | Remove-AppxProvisionedPackage -Online"
```

| Setting | Value |
| --- | --- |
| Installer type | Command line |
| Required installation time | 10 minutes |
| Install behavior | System |
| Device restart behavior | No specific action |
| Return codes | 0 and 1707 success; 3010 soft reboot; 1641 hard reboot; 1618 retry |

<img width="800" alt="Intune program commands and system installation behavior" src="images/intune-program.png">
<br>
<sub><strong>Figure 2.</strong> Program commands, installation behavior and return codes.</sub>

> The reference uninstall command removes provisioning, not necessarily registrations for existing users. Validate the package match and uninstall behavior on a pilot device.

### Step 3 – Configure requirements

| Setting | Value |
| --- | --- |
| Architecture check | Yes |
| Architecture | x64 only |
| Minimum operating system | Windows 10 22H2 |
| Disk space, memory, logical processors, CPU speed | Not specified |

<img width="800" alt="Intune x64 architecture and operating system requirements" src="images/intune-requirements.png">
<br>
<sub><strong>Figure 3.</strong> Operating system and architecture requirements.</sub>

### Step 4 – Configure detection

Select **Use a custom detection script** and upload `Detect-Claude.ps1` directly.

| Setting | Value |
| --- | --- |
| Rules format | Use a custom detection script |
| Run script as a 32-bit process on 64-bit clients | No |
| Enforce script signature check and run script silently | No |

<img width="800" alt="Intune detection configuration showing Detect-Claude.ps1" src="images/intune-detection.png">
<br>
<sub><strong>Figure 4.</strong> Uploading the custom detection script.</sub>

### Step 5 – Dependencies and supersedence

No Intune dependencies or supersedence rules were required for the initial reference deployment.

### Step 6 – Assign the application

Test with a pilot group first. For the documented final configuration, under **Required**, add **All devices**. Leave **Available for enrolled devices** and **Uninstall** without assignments.

| Setting | Value |
| --- | --- |
| Group mode | Included |
| Group | All devices |
| Status | Active |
| End-user notifications | Show all toast notifications |
| Availability | As soon as possible |
| Installation deadline | As soon as possible |
| Restart grace period | Disabled |
| Delivery optimization priority | Download content in background |

Review and create the application, then follow the [deployment verification procedure](verify-deployment.md).
