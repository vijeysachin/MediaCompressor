<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="MediaCompressor.Compressor.Default" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>MediaCompressor — Bulk Media Compression</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #0f0c29, #302b63, #24243e);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            color: #fff;
            padding: 40px 20px;
        }

        .brand {
            text-align: center;
            margin-bottom: 50px;
        }

            .brand h1 {
                font-size: 3rem;
                font-weight: 800;
                letter-spacing: 2px;
                background: linear-gradient(90deg, #a78bfa, #60a5fa, #34d399);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
                background-clip: text;
            }

            .brand p {
                margin-top: 10px;
                font-size: 1.1rem;
                color: #a0aec0;
            }

        .cards {
            display: flex;
            gap: 30px;
            flex-wrap: wrap;
            justify-content: center;
        }

        .card {
            background: rgba(255,255,255,0.07);
            border: 1px solid rgba(255,255,255,0.12);
            backdrop-filter: blur(12px);
            border-radius: 20px;
            padding: 40px 36px;
            width: 300px;
            text-align: center;
            transition: transform 0.3s, box-shadow 0.3s;
            cursor: pointer;
            text-decoration: none;
            color: inherit;
            display: block;
        }

            .card:hover {
                transform: translateY(-8px);
                box-shadow: 0 20px 50px rgba(0,0,0,0.4);
                border-color: rgba(255,255,255,0.3);
            }

        .card-icon {
            font-size: 3.5rem;
            margin-bottom: 20px;
        }

        .card h2 {
            font-size: 1.5rem;
            font-weight: 700;
            margin-bottom: 12px;
        }

        .card p {
            font-size: 0.95rem;
            color: #a0aec0;
            line-height: 1.6;
        }

        .card-video {
            border-top: 3px solid #a78bfa;
        }

        .card-image {
            border-top: 3px solid #34d399;
        }

        .badge {
            display: inline-block;
            margin-top: 16px;
            padding: 6px 16px;
            border-radius: 20px;
            font-size: 0.82rem;
            font-weight: 600;
            letter-spacing: 1px;
        }

        .badge-video {
            background: rgba(167,139,250,0.2);
            color: #a78bfa;
        }

        .badge-image {
            background: rgba(52,211,153,0.2);
            color: #34d399;
        }

        footer {
            margin-top: 60px;
            font-size: 0.85rem;
            color: #4a5568;
        }
    </style>
</head>
<body>
    <div class="brand">
        <h1>⚡ MediaCompressor</h1>
        <p>Bulk compress videos and images with maximum quality retention</p>
    </div>

    <div class="cards">
        <a class="card card-video" href="VideoCompress.aspx">
            <div class="card-icon">🎬</div>
            <h2>Video Compressor</h2>
            <p>Compress entire folders of MP4, AVI, MOV, MKV files using H.264 encoding with FFmpeg.</p>
            <span class="badge badge-video">H.264 · FFmpeg</span>
        </a>

        <a class="card card-image" href="ImageCompress.aspx">
            <div class="card-icon">🖼️</div>
            <h2>Image Compressor</h2>
            <p>Compress JPG, PNG, BMP, WebP files in bulk with adjustable quality settings.</p>
            <span class="badge badge-image">JPEG · Quality Control</span>
        </a>
    </div>

    <footer>
        <div style="text-align: center;">
            <p style="font-size: 0.85rem; color: #4a5568; margin-bottom: 8px;">
                MediaCompressor &copy; <%= DateTime.Now.Year %> — All rights reserved
       
            </p>
            <p style="font-size: 0.82rem; color: #4a5568;">
                Developed by 
           
                <span style="background: linear-gradient(90deg,#a78bfa,#60a5fa,#34d399); -webkit-background-clip: text; -webkit-text-fill-color: transparent; background-clip: text; font-weight: 700; font-size: 0.88rem;">Vijey Sachin A
            </span>
            </p>
        </div>
    </footer>
</body>
</html>