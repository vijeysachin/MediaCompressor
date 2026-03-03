using System;
using System.Configuration;
using System.IO;
using System.Linq;
using MediaCompressor.Models;
using MediaCompressor.Services;

namespace MediaCompressor.Compressor
{
    public partial class VideoCompress : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            resultsSection.Style["display"] = "none";
            errBox.Style["display"] = "none";

            if (!IsPostBack)
            {
                ddlPreset.SelectedValue = "fast";
                ddlAudio.SelectedValue = "128k";
            }
        }

        protected void btnCompress_Click(object sender, EventArgs e)
        {
            // PUT A BREAKPOINT HERE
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

            string ffmpegPath = ConfigurationManager.AppSettings["FfmpegPath"];
            string fullFfmpeg = Server.MapPath("~/" + ffmpegPath);

            if (!File.Exists(fullFfmpeg))
            {
                ShowError($"FFmpeg not found at: {fullFfmpeg}. Please place ffmpeg.exe in the tools/ folder.");
                return;
            }

            string[] videoExts = ConfigurationManager.AppSettings["VideoExts"]
                .Split(new[] { ',' }, StringSplitOptions.RemoveEmptyEntries)
                .Select(x => x.Trim().ToLower()).ToArray();

            int crf = 23;
            int.TryParse(txtCrf.Text.Trim(), out crf);

            var settings = new VideoSettings
            {
                InputDir = inputDir,
                OutputDir = Path.Combine(inputDir, "Compressed_Videos"),
                FfmpegPath = fullFfmpeg,
                VideoExts = videoExts,
                Crf = crf,
                Preset = ddlPreset.SelectedValue,
                AudioBitrate = ddlAudio.SelectedValue
            };

            var videoFiles = settings.VideoExts
                .SelectMany(ext => Directory.GetFiles(settings.InputDir, "*" + ext,
                                                      SearchOption.TopDirectoryOnly))
                .ToArray();

            if (videoFiles.Length == 0)
            {
                ShowError("No supported video files found in the selected folder.");
                return;
            }

            Directory.CreateDirectory(settings.OutputDir);

            try
            {
                var compressor = new VideoCompressor(settings);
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
                LogService.LogError("VideoCompress error", ex);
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