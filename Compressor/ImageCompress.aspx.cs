using System;
using System.Configuration;
using System.IO;
using System.Linq;
using MediaCompressor.Models;
using MediaCompressor.Services;

namespace MediaCompressor.Compressor
{
    public partial class ImageCompress : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            resultsSection.Style["display"] = "none";
            errBox.Style["display"] = "none";
        }

        protected void btnCompress_Click(object sender, EventArgs e)
        {
            resultsSection.Style["display"] = "none";
            errBox.Style["display"] = "none";

            string inputDir = txtInputDir.Text.Trim();

            if (string.IsNullOrEmpty(inputDir))
            {
                ShowError("Please enter a folder path.");
                return;
            }

            if (!Directory.Exists(inputDir))
            {
                ShowError($"Folder not found: {inputDir}");
                return;
            }

            string[] imageExts = ConfigurationManager.AppSettings["ImageExts"]
                .Split(new[] { ',' }, StringSplitOptions.RemoveEmptyEntries)
                .Select(x => x.Trim().ToLower()).ToArray();

            int quality = 80;
            int.TryParse(hidQuality.Value, out quality);
            if (quality < 1 || quality > 100) quality = 80;

            var settings = new ImageSettings
            {
                InputDir = inputDir,
                OutputDir = Path.Combine(inputDir, "Compressed_Images"),
                ImageExts = imageExts,
                Quality = quality
            };

            var imageFiles = settings.ImageExts
                .SelectMany(ext => Directory.GetFiles(settings.InputDir, "*" + ext,
                                                      SearchOption.TopDirectoryOnly))
                .ToArray();

            if (imageFiles.Length == 0)
            {
                ShowError("No supported image files found in the selected folder.");
                return;
            }

            Directory.CreateDirectory(settings.OutputDir);

            try
            {
                var compressor = new ImageCompressor(settings);
                var results = compressor.CompressAll();

                long totalOriginal = 0, totalCompressed = 0;
                foreach (var r in results)
                {
                    totalOriginal += r.OriginalSizeBytes;
                    if (r.Success) totalCompressed += r.CompressedSizeBytes;
                }

                double origMB = totalOriginal / (1024.0 * 1024.0);
                double compMB = totalCompressed / (1024.0 * 1024.0);
                double savedMB = origMB - compMB;
                double savedPct = origMB > 0 ? (savedMB / origMB) * 100 : 0;

                litTotalFiles.Text = results.Count.ToString();
                litOriginalSize.Text = $"{origMB:F1} MB";
                litCompressedSize.Text = $"{compMB:F1} MB";
                litSaved.Text = $"{savedMB:F1} MB ({savedPct:F0}%)";

                rptResults.DataSource = results;
                rptResults.DataBind();

                resultsSection.Style["display"] = "block";
            }
            catch (Exception ex)
            {
                LogService.LogError("ImageCompress error", ex);
                ShowError("An error occurred during compression. Check App_Data/Logs for details.");
            }
        }

        private void ShowError(string msg)
        {
            errBox.InnerHtml = "⚠️ " + msg;
            errBox.Style["display"] = "block";
        }
    }
}