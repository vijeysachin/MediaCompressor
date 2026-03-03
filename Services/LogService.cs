using System;
using System.IO;
using System.Web;

namespace MediaCompressor.Services
{
    public static class LogService
    {
        public static void LogError(string message, Exception ex = null)
        {
            try
            {
                string logDir = HttpContext.Current != null
                    ? HttpContext.Current.Server.MapPath("~/App_Data/Logs")
                    : Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "App_Data", "Logs");

                Directory.CreateDirectory(logDir);
                string logFile = Path.Combine(logDir, $"ErrorLog_{DateTime.Now:yyyyMMdd}.txt");

                using (var sw = new StreamWriter(logFile, true))
                {
                    sw.WriteLine($"[{DateTime.Now:HH:mm:ss}] {message}");
                    if (ex != null)
                    {
                        sw.WriteLine($"Exception: {ex.GetType().Name} - {ex.Message}");
                        sw.WriteLine(ex.StackTrace);
                    }
                    sw.WriteLine("---------------------------------------------------");
                }
            }
            catch { }
        }
    }
}