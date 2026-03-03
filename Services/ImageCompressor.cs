using System;
using System.Collections.Generic;
using System.Drawing;
using System.Drawing.Imaging;
using System.IO;
using System.Linq;
using MediaCompressor.Models;

namespace MediaCompressor.Services
{
    public class ImageCompressor
    {
        private readonly ImageSettings _settings;

        public ImageCompressor(ImageSettings settings)
        {
            _settings = settings;
        }

        public List<CompressionResult> CompressAll()
        {
            var results = new List<CompressionResult>();

            foreach (var ext in _settings.ImageExts)
            {
                var files = Directory.GetFiles(_settings.InputDir, "*" + ext,
                                               SearchOption.TopDirectoryOnly);
                foreach (var file in files)
                {
                    var result = CompressImage(file);
                    results.Add(result);
                }
            }

            return results;
        }

        private CompressionResult CompressImage(string inputFile)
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
                string ext = Path.GetExtension(inputFile).ToLower();

                using (var original = Image.FromFile(inputFile))
                {
                    // For PNG — convert to high-quality JPEG to reduce size significantly
                    if (ext == ".png")
                    {
                        string jpgOutput = Path.Combine(_settings.OutputDir,
                            Path.GetFileNameWithoutExtension(fileName) + ".jpg");

                        SaveAsJpeg(original, jpgOutput, _settings.Quality);

                        result.FileName = Path.GetFileName(jpgOutput);
                        result.CompressedSizeBytes = new FileInfo(jpgOutput).Length;
                    }
                    else if (ext == ".jpg" || ext == ".jpeg")
                    {
                        SaveAsJpeg(original, outputFile, _settings.Quality);
                        result.CompressedSizeBytes = new FileInfo(outputFile).Length;
                    }
                    else if (ext == ".bmp")
                    {
                        // BMP → JPEG conversion
                        string jpgOutput = Path.Combine(_settings.OutputDir,
                            Path.GetFileNameWithoutExtension(fileName) + ".jpg");
                        SaveAsJpeg(original, jpgOutput, _settings.Quality);
                        result.FileName = Path.GetFileName(jpgOutput);
                        result.CompressedSizeBytes = new FileInfo(jpgOutput).Length;
                    }
                    else if (ext == ".webp")
                    {
                        // WebP → save as JPEG
                        string jpgOutput = Path.Combine(_settings.OutputDir,
                            Path.GetFileNameWithoutExtension(fileName) + ".jpg");
                        SaveAsJpeg(original, jpgOutput, _settings.Quality);
                        result.FileName = Path.GetFileName(jpgOutput);
                        result.CompressedSizeBytes = new FileInfo(jpgOutput).Length;
                    }
                    else
                    {
                        SaveAsJpeg(original, outputFile, _settings.Quality);
                        result.CompressedSizeBytes = new FileInfo(outputFile).Length;
                    }
                }

                result.Success = true;
            }
            catch (Exception ex)
            {
                result.Success = false;
                result.ErrorMessage = ex.Message;
            }

            return result;
        }

        private void SaveAsJpeg(Image image, string outputPath, int quality)
        {
            var jpegEncoder = GetEncoder(ImageFormat.Jpeg);
            var encoderParams = new EncoderParameters(1);
            encoderParams.Param[0] = new EncoderParameter(Encoder.Quality, (long)quality);
            image.Save(outputPath, jpegEncoder, encoderParams);
        }

        private ImageCodecInfo GetEncoder(ImageFormat format)
        {
            var codecs = ImageCodecInfo.GetImageDecoders();
            return codecs.FirstOrDefault(c => c.FormatID == format.Guid);
        }
    }
}