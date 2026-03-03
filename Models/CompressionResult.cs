using System;

namespace MediaCompressor.Models
{
    public class CompressionResult
    {
        public string FileName { get; set; }
        public long OriginalSizeBytes { get; set; }
        public long CompressedSizeBytes { get; set; }
        public bool Success { get; set; }
        public string ErrorMessage { get; set; }

        public double OriginalSizeMB => Math.Round(OriginalSizeBytes / (1024.0 * 1024.0), 2);
        public double CompressedSizeMB => Math.Round(CompressedSizeBytes / (1024.0 * 1024.0), 2);
        public double SavedMB => Math.Round(OriginalSizeMB - CompressedSizeMB, 2);
        public double SavedPercent => OriginalSizeBytes > 0
            ? Math.Round((1.0 - (double)CompressedSizeBytes / OriginalSizeBytes) * 100, 1)
            : 0;
    }
}