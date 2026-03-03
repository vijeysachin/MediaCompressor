using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using MediaCompressor.Models;

namespace MediaCompressor.Services
{
    public class VideoCompressor
    {
        private readonly VideoSettings _settings;

        public VideoCompressor(VideoSettings settings)
        {
            _settings = settings;
        }

        public List<CompressionResult> CompressAll()
        {
            var results = new List<CompressionResult>();

            foreach (var ext in _settings.VideoExts)
            {
                var files = Directory.GetFiles(_settings.InputDir, "*" + ext,
                                               SearchOption.TopDirectoryOnly);
                foreach (var file in files)
                {
                    var result = CompressVideo(file);
                    results.Add(result);
                }
            }

            return results;
        }

        private CompressionResult CompressVideo(string inputFile)
        {
            string fileName = Path.GetFileName(inputFile);
            string outputFile = Path.Combine(_settings.OutputDir, fileName);
            long originalSize = new FileInfo(inputFile).Length;

            var result = new CompressionResult
            {
                FileName = fileName,
                OriginalSizeBytes = originalSize
            };

            try
            {
                // -y = overwrite output if exists
                // -vcodec libx264 = H.264 codec (best compression/quality balance)
                // -crf = quality (18-28 is good; lower = better quality, larger file)
                // -preset = speed vs compression tradeoff
                // -b:a = audio bitrate
                string args = $"-y -i \"{inputFile}\" -vcodec libx264 " +
                              $"-crf {_settings.Crf} -preset {_settings.Preset} " +
                              $"-b:a {_settings.AudioBitrate} \"{outputFile}\"";

                var process = new Process
                {
                    StartInfo = new ProcessStartInfo
                    {
                        FileName = _settings.FfmpegPath,
                        Arguments = args,
                        UseShellExecute = false,
                        RedirectStandardError = true,
                        RedirectStandardOutput = true,
                        CreateNoWindow = true
                    }
                };

                process.Start();
                process.BeginOutputReadLine();
                process.BeginErrorReadLine();
                process.WaitForExit();

                if (File.Exists(outputFile))
                {
                    result.CompressedSizeBytes = new FileInfo(outputFile).Length;
                    result.Success = true;
                }
                else
                {
                    result.Success = false;
                    result.ErrorMessage = "Output file was not created.";
                }
            }
            catch (Exception ex)
            {
                result.Success = false;
                result.ErrorMessage = ex.Message;
            }

            return result;
        }
    }
}