AMIT PORTFOLIO - CLEAN REBUILD / APPLICATION CONTROL TROUBLESHOOTING

WHAT THE ERROR MEANS
The reported exception is HRESULT 0x800711C7 and the assembly loader fails
when it tries to load AmitPortfolio.dll from the project's bin directory.
The supplied Web.config does not contain an explicit <add assembly="AmitPortfolio"/>
entry. AmitPortfolio.dll is the normal output of this ASP.NET Web Application
project (AmitPortfolio.csproj: OutputType=Library, AssemblyName=AmitPortfolio).
Therefore deleting a Web.config assembly entry or renaming the DLL is not an
appropriate source-code fix. Windows is rejecting the DLL at load time.

CLEAN REBUILD
1. Extract this ZIP to a short local folder, e.g. D:\Projects\AmitPortfolio.
   Avoid OneDrive, Downloads, network shares, and synchronized folders while testing.
2. Close Visual Studio and any IIS Express browser/debug session.
3. Right-click Prepare-And-Build.ps1 > Run with PowerShell, or run from an
   ordinary PowerShell window:
       Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
       .\Prepare-And-Build.ps1
   This script only removes project build output/cache and unblocks downloaded
   files. It does NOT disable or bypass Windows security policy.
4. Open AmitPortfolio.sln in Visual Studio.
5. Build > Rebuild Solution, then run using IIS Express.

IF 0x800711C7 STILL APPEARS
A clean rebuild cannot override Windows Application Control. Check the block
record in Event Viewer (Applications and Services Logs > Microsoft > Windows >
CodeIntegrity > Operational; also check AppLocker logs if managed by policy).
Note the timestamp and blocked file path. If this is a managed device, give the
record to the device administrator and ask them to review/allow the locally
built AmitPortfolio.dll and any blocked dependency under the applicable policy.
Do not disable Smart App Control, WDAC, AppLocker, antivirus, or other security
controls to work around this error. If this is your personal PC, use Windows
Security / Event Viewer diagnostics or Microsoft support to identify the exact
policy. A policy owner must authorize any required allow rule.

SMTP SECURITY
The password in the uploaded original archive was exposed. It has been replaced
with a placeholder in this package. Revoke the exposed Google App Password and
create a new one. Put the new value in Web.config locally; do not upload it or
commit it to source control. This SMTP setting is unrelated to HRESULT 0x800711C7.

PROJECT
ASP.NET Web Application, C#, .NET Framework 4.8. Source files and static assets
are retained. Generated bin/obj/.vs outputs have been removed intentionally.
