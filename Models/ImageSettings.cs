using System;

namespace MediaCompressor.Models
{
    public class ImageSettings
    {
        public string InputDir { get; set; }
        public string OutputDir { get; set; }
        public string[] ImageExts { get; set; }
        public int Quality { get; set; }
    }
}