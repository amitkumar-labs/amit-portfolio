# Amit Kumar Jayswal — ASP.NET Framework 4.8 Portfolio

This package keeps the existing portfolio design and converts the site to a classic **ASP.NET Web Forms application on .NET Framework 4.8**. It is not ASP.NET Core and contains no `Program.cs` or .NET SDK startup project.

## Included
- Original responsive portfolio design, styling, portrait and project details.
- Both **Download CV** buttons use `assets/files/Amit_Kumar_Jayswal_CV.pdf`.
- `Default.aspx` is the website homepage.
- `Default.aspx.cs` contains the server-side `SubmitContact` WebMethod.
- Contact form sends visitor name, email, subject and message to the admin inbox; visitor name/email are set as Reply-To.
- Server-side validation, HTML encoding and basic per-IP throttling (5 submissions per 10 minutes).

## Run on Windows
1. Install **Visual Studio 2022** with the **ASP.NET and web development** workload.
2. Ensure the **.NET Framework 4.8 Developer Pack / Targeting Pack** is installed.
3. Extract this ZIP.
4. Extract the ZIP to a new folder (do not overwrite the previous extraction), then open `AmitPortfolio.sln` in Visual Studio 2026.
5. Set `AmitPortfolio` as the startup project if needed.
6. Press **F5** or click **IIS Express**.
7. The website opens in your browser. Do not open `Default.aspx` as a local file.

## Configure email delivery
The contact form requires SMTP settings. Open `Web.config` and fill these values under `appSettings`:

- `SmtpHost` — SMTP server hostname.
- `SmtpPort` — commonly `587`.
- `SmtpEnableSsl` — `true`.
- `SmtpUser` — SMTP login.
- `SmtpPassword` — SMTP password or provider app password.
- `SmtpFromEmail` — verified sender email address.
- `AdminEmail` — recipient (currently `amitkumarJayswal037@gmail.com`).

For Gmail, use `smtp.gmail.com`, port `587`, SSL enabled, your Gmail address as `SmtpUser` and a Google App Password as `SmtpPassword` (not your normal Gmail password). Keep the Web.config file private and do not commit SMTP secrets to a public repository. For production, store secrets in protected server configuration rather than a public source repository.

## Hosting
Publish/deploy this ASP.NET Framework 4.8 Web Application to Windows hosting with IIS and .NET Framework 4.8 enabled. Linux/static-only hosting will not run classic ASP.NET Framework Web Forms.

## Visual Studio 2026 compatibility\nThe solution uses the C# project type in the solution file and declares the classic ASP.NET Web Application project type in the project file. It targets .NET Framework 4.8.\n\n## Notes
- The source package was structurally checked, including homepage assets, CV file references and contact endpoint wiring. A full IIS/Visual Studio build cannot be executed in this environment, so please build once in Visual Studio on your Windows machine.
- Email delivery is not enabled until valid SMTP settings are configured.


## Build fix (VS 2026)
The project explicitly references `System.Web.Services` for the Web Forms `[WebMethod]` attribute and keeps `System.Web.Extensions` for `[ScriptMethod]`. If Visual Studio has the solution open while replacing files, close it first, extract this version into a new folder, and reopen the solution.

## Fixes for UTF-8 project symbols and contact email validation
- `Web.config` explicitly sets ASP.NET request, response and file encodings to UTF-8 so Unicode project symbols render correctly under IIS Express.
- The client-side email regex uses proper JavaScript regular-expression escapes and also checks the browser email input validity.
- Server-side email validation compares the parsed email address case-insensitively.
After replacing the project, close IIS Express, rebuild the solution and restart the site.
