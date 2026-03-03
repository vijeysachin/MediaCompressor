using System;

namespace MediaCompressor.Models
{
    public class VideoSettings
    {
        public string InputDir { get; set; }
        public string OutputDir { get; set; }
        public string FfmpegPath { get; set; }
        public string[] VideoExts { get; set; }
        public int Crf { get; set; }
        public string Preset { get; set; }
        public string AudioBitrate { get; set; }
    }
}