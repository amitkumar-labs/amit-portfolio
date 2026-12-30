using System;
using System.Configuration;
using System.Net;
using System.Net.Mail;
using System.Web;
using System.Web.Services;
using System.Web.Script.Services;

namespace AmitPortfolio
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) { }

        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public static object SubmitContact(string name, string email, string subject, string message)
        {
            name = (name ?? String.Empty).Trim();
            email = (email ?? String.Empty).Trim();
            subject = (subject ?? String.Empty).Trim();
            message = (message ?? String.Empty).Trim();

            if (String.IsNullOrWhiteSpace(name) || name.Length > 120 ||
                String.IsNullOrWhiteSpace(email) || email.Length > 254 ||
                !IsValidEmail(email) ||
                String.IsNullOrWhiteSpace(subject) || subject.Length > 180 ||
                String.IsNullOrWhiteSpace(message) || message.Length > 5000)
                throw new HttpException(400, "Please provide valid name, email, subject and message fields.");

            // Lightweight per-IP throttling: maximum five enquiries in ten minutes.
            string ip = HttpContext.Current.Request.UserHostAddress ?? "unknown";
            string cacheKey = "portfolio_contact_" + ip;
            object sync = HttpRuntime.Cache.Get("portfolio_contact_lock") ?? new object();
            lock (sync)
            {
                int count = (HttpRuntime.Cache.Get(cacheKey) is int) ? (int)HttpRuntime.Cache.Get(cacheKey) : 0;
                if (count >= 5)
                    throw new HttpException(429, "Too many requests. Please try again in a few minutes.");
                HttpRuntime.Cache.Insert(cacheKey, count + 1, null, DateTime.UtcNow.AddMinutes(10),
                    System.Web.Caching.Cache.NoSlidingExpiration);
                HttpRuntime.Cache.Insert("portfolio_contact_lock", sync, null,
                    System.Web.Caching.Cache.NoAbsoluteExpiration,
                    System.Web.Caching.Cache.NoSlidingExpiration);
            }

            string host = ConfigurationManager.AppSettings["SmtpHost"];
            string user = ConfigurationManager.AppSettings["SmtpUser"];
            //string password = ConfigurationManager.AppSettings["SmtpPassword"];
            string password =     Environment.GetEnvironmentVariable("SMTP_PASSWORD");

            if (string.IsNullOrWhiteSpace(password))
            {
                throw new ConfigurationErrorsException("SMTP_PASSWORD is not configured.");
            }

            string from = ConfigurationManager.AppSettings["SmtpFromEmail"];
            string admin = ConfigurationManager.AppSettings["AdminEmail"] ?? "amitkumarJayswal037@gmail.com";
            int port;
            if (!Int32.TryParse(ConfigurationManager.AppSettings["SmtpPort"], out port)) port = 587;
            bool enableSsl = !String.Equals(ConfigurationManager.AppSettings["SmtpEnableSsl"], "false", StringComparison.OrdinalIgnoreCase);

            if (String.IsNullOrWhiteSpace(host) || String.IsNullOrWhiteSpace(user) ||
                String.IsNullOrWhiteSpace(password) || String.IsNullOrWhiteSpace(from))
                throw new HttpException(503, "Contact email is not configured. Please try again later.");


            try
            {
                using (MailMessage mail = new MailMessage())
                {
                    // Sender: Your authenticated SMTP email
                    mail.From = new MailAddress(
                        from,
                        "Amit Kumar - Portfolio"
                    );

                    // Recipient: Your email address
                    mail.To.Add(new MailAddress(admin));

                    // Visitor's email: Use Reply to respond directly
                    mail.ReplyToList.Add(
                        new MailAddress(email, name)
                    );

                    // Email subject
                    mail.Subject = "New Portfolio Enquiry: " + subject;

                    mail.IsBodyHtml = true;

                    // Email body
                    mail.Body =
                        "<div style='font-family:Arial,sans-serif;" +
                        "max-width:650px;margin:auto;color:#333;'>" +

                        "<h2 style='color:#2563eb;'>New Portfolio Enquiry</h2>" +

                        "<p>Hello Amit,</p>" +

                        "<p>You have received a new message through your " +
                        "portfolio website.</p>" +

                        "<hr style='border:0;border-top:1px solid #ddd;'>" +

                        "<h3 style='color:#333;'>Contact Details</h3>" +

                        "<p><strong>Name:</strong> " +
                        Html(name) + "</p>" +

                        "<p><strong>Email:</strong> " +
                        Html(email) + "</p>" +

                        "<p><strong>Subject:</strong> " +
                        Html(subject) + "</p>" +

                        "<h3 style='color:#333;'>Message</h3>" +

                        "<div style='background:#f5f7fa;" +
                        "padding:15px;border-radius:6px;'>" +

                        Html(message)
                            .Replace("\r\n", "<br>")
                            .Replace("\n", "<br>") +

                        "</div>" +

                        "<hr style='border:0;border-top:1px solid #ddd;'>" +

                        "<p style='font-size:12px;color:#777;'>" +
                        "This email was automatically generated from " +
                        "your portfolio contact form.</p>" +

                        "</div>";

                    using (SmtpClient smtp = new SmtpClient(host, port))
                    {
                        smtp.EnableSsl = enableSsl;
                        smtp.Credentials = new NetworkCredential(user, password);
                        smtp.DeliveryMethod = SmtpDeliveryMethod.Network;
                        smtp.Timeout = 20000;

                        smtp.Send(mail);
                    }
                }

                return new
                {
                    success = true,
                    message = "Thank you! Your message has been sent successfully."
                };
            }
            catch (HttpException)
            {
                throw;
            }
            catch (Exception ex)
            {
                System.Diagnostics.Trace.TraceError(
                    "Contact Form SMTP Error: {0}", ex.ToString());

                throw new HttpException(
                    502,
                    "We could not send your message right now. Please try again later."
                );
            }
        }

        private static bool IsValidEmail(string value)
        {
            try { MailAddress address = new MailAddress(value); return String.Equals(address.Address, value, StringComparison.OrdinalIgnoreCase); }
            catch { return false; }
        }

        private static string Html(string value)
        {
            return HttpUtility.HtmlEncode(value ?? String.Empty);
        }
    }
}
