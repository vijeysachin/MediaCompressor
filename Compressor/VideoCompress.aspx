<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="VideoCompress.aspx.cs"
    Inherits="MediaCompressor.Compressor.VideoCompress" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Video Compressor — MediaCompressor</title>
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
            color: #fff;
            padding: 30px 20px;
        }

        .top-nav {
            margin-bottom: 30px;
        }

        .back-btn {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            color: #a78bfa;
            text-decoration: none;
            font-size: 0.95rem;
            font-weight: 600;
            transition: gap 0.2s;
        }

            .back-btn:hover {
                gap: 12px;
            }

        .container {
            max-width: 860px;
            margin: 0 auto;
        }

        .page-header {
            text-align: center;
            margin-bottom: 36px;
        }

            .page-header h1 {
                font-size: 2.4rem;
                font-weight: 800;
                background: linear-gradient(90deg, #a78bfa, #60a5fa);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
                background-clip: text;
            }

            .page-header p {
                margin-top: 8px;
                color: #a0aec0;
                font-size: 1rem;
            }

        .card {
            background: rgba(255,255,255,0.06);
            border: 1px solid rgba(255,255,255,0.1);
            backdrop-filter: blur(12px);
            border-radius: 18px;
            padding: 32px;
            margin-bottom: 24px;
        }

            .card h3 {
                font-size: 1.1rem;
                font-weight: 700;
                margin-bottom: 20px;
                color: #e2e8f0;
                border-left: 3px solid #a78bfa;
                padding-left: 12px;
            }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            font-size: 0.88rem;
            font-weight: 600;
            color: #a0aec0;
            margin-bottom: 8px;
            letter-spacing: 0.5px;
            text-transform: uppercase;
        }

        input[type="text"], select {
            width: 100%;
            padding: 12px 16px;
            background: rgba(255,255,255,0.08);
            border: 1px solid rgba(255,255,255,0.15);
            border-radius: 10px;
            color: #fff;
            font-size: 0.97rem;
            outline: none;
            transition: border-color 0.2s, background 0.2s;
        }

            input[type="text"]:focus, select:focus {
                border-color: #a78bfa;
                background: rgba(167,139,250,0.1);
            }

            select option {
                background: #1e1b4b;
                color: #fff;
            }

        .grid-2 {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
        }

        .hint {
            font-size: 0.8rem;
            color: #718096;
            margin-top: 5px;
        }

        .submit-btn {
            width: 100%;
            padding: 15px;
            background: linear-gradient(135deg, #a78bfa, #7c3aed);
            border: none;
            border-radius: 12px;
            color: #fff;
            font-size: 1.05rem;
            font-weight: 700;
            cursor: pointer;
            letter-spacing: 1px;
            transition: opacity 0.2s, transform 0.2s;
            margin-top: 8px;
        }

            .submit-btn:hover {
                opacity: 0.88;
                transform: translateY(-2px);
            }

            .submit-btn:disabled {
                opacity: 0.5;
                cursor: not-allowed;
                transform: none;
            }

        /* Progress */
        .progress-wrap {
            display: none;
            margin-top: 24px;
        }

        .progress-label {
            font-size: 0.9rem;
            color: #a0aec0;
            margin-bottom: 8px;
        }

        .progress-bar-bg {
            background: rgba(255,255,255,0.1);
            border-radius: 50px;
            height: 10px;
            overflow: hidden;
        }

        .progress-bar-fill {
            height: 100%;
            background: linear-gradient(90deg, #a78bfa, #60a5fa);
            border-radius: 50px;
            width: 0%;
            transition: width 0.4s;
            animation: pulse 1.5s infinite;
        }

        @keyframes pulse {
            0%, 100% {
                opacity: 1;
            }

            50% {
                opacity: 0.7;
            }
        }

        /* Results */
        .results-section {
            display: none;
        }

        .summary-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(160px, 1fr));
            gap: 16px;
            margin-bottom: 24px;
        }

        .summary-box {
            background: rgba(255,255,255,0.05);
            border-radius: 12px;
            padding: 18px;
            text-align: center;
            border: 1px solid rgba(255,255,255,0.08);
        }

            .summary-box .val {
                font-size: 1.7rem;
                font-weight: 800;
                background: linear-gradient(90deg, #a78bfa, #60a5fa);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
                background-clip: text;
            }

            .summary-box .lbl {
                font-size: 0.78rem;
                color: #718096;
                margin-top: 4px;
                text-transform: uppercase;
                letter-spacing: 0.5px;
            }

        table {
            width: 100%;
            border-collapse: collapse;
            font-size: 0.9rem;
        }

        thead tr {
            background: rgba(167,139,250,0.15);
        }

        th {
            padding: 12px 14px;
            text-align: left;
            font-size: 0.78rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            color: #a78bfa;
        }

        td {
            padding: 11px 14px;
            border-bottom: 1px solid rgba(255,255,255,0.05);
            color: #e2e8f0;
        }

        tr:hover td {
            background: rgba(255,255,255,0.03);
        }

        .badge-ok {
            display: inline-block;
            padding: 3px 10px;
            background: rgba(52,211,153,0.15);
            color: #34d399;
            border-radius: 20px;
            font-size: 0.78rem;
            font-weight: 600;
        }

        .badge-err {
            display: inline-block;
            padding: 3px 10px;
            background: rgba(252,129,74,0.15);
            color: #fc814a;
            border-radius: 20px;
            font-size: 0.78rem;
            font-weight: 600;
        }

        .err-msg {
            color: #fc814a;
            font-size: 0.9rem;
            background: rgba(252,129,74,0.1);
            border: 1px solid rgba(252,129,74,0.25);
            border-radius: 10px;
            padding: 14px 18px;
            margin-bottom: 20px;
            display: none;
        }

        @media (max-width: 640px) {
            .grid-2 {
                grid-template-columns: 1fr;
            }

            .page-header h1 {
                font-size: 1.8rem;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="top-nav">
                <a class="back-btn" href="Default.aspx">← Back to Home</a>
            </div>

            <div class="page-header" style="position: relative;">
                <h1>🎬 Video Compressor</h1>
                <p>Enter the folder path containing your videos — all files will be compressed in bulk.</p>
                <button onclick="$('#helpModal').fadeIn(200); return false;"
                    style="position: absolute; top: 0; right: 0; background: rgba(167,139,250,0.2); border: 1px solid #a78bfa; color: #a78bfa; border-radius: 50%; width: 36px; height: 36px; font-size: 1rem; font-weight: 800; cursor: pointer;">
                    ?
                </button>
            </div>


            <div class="err-msg" id="errBox" runat="server"></div>

            <div class="card">
                <h3>⚙️ Compression Settings</h3>

                <div class="form-group">
                    <label>📁 Input Folder Path</label>
                    <asp:TextBox ID="txtInputDir" runat="server" placeholder="e.g. F:\Videos"
                        CssClass="" Style="width: 100%; padding: 12px 16px; background: rgba(255,255,255,0.08); border: 1px solid rgba(255,255,255,0.15); border-radius: 10px; color: #fff; font-size: 0.97rem; outline: none;" />
                    <p class="hint">Enter the full folder path. A <strong>Compressed_Videos</strong> subfolder will be created automatically.</p>
                </div>

                <div class="grid-2">
                    <div class="form-group">
                        <label>CRF Quality (0–51)</label>
                        <asp:TextBox ID="txtCrf" runat="server" Text="23"
                            Style="width: 100%; padding: 12px 16px; background: rgba(255,255,255,0.08); border: 1px solid rgba(255,255,255,0.15); border-radius: 10px; color: #fff; font-size: 0.97rem; outline: none;" />
                        <p class="hint">Lower = better quality. 18–28 recommended.</p>
                    </div>

                    <div class="form-group">
                        <label>Preset</label>
                        <asp:DropDownList ID="ddlPreset" runat="server"
                            Style="width: 100%; padding: 12px 16px; background: rgba(30,27,75,0.9); border: 1px solid rgba(255,255,255,0.15); border-radius: 10px; color: #fff; font-size: 0.97rem; outline: none;">
                            <asp:ListItem Value="ultrafast">ultrafast (Fastest)</asp:ListItem>
                            <asp:ListItem Value="superfast">superfast</asp:ListItem>
                            <asp:ListItem Value="fast">fast</asp:ListItem>
                            <asp:ListItem Value="medium">medium</asp:ListItem>
                            <asp:ListItem Value="slow">slow</asp:ListItem>
                            <asp:ListItem Value="veryslow">veryslow</asp:ListItem>
                        </asp:DropDownList>
                        <p class="hint">Slower = better compression.</p>
                    </div>
                </div>

                <div class="form-group">
                    <label>Audio Bitrate</label>
                    <asp:DropDownList ID="ddlAudio" runat="server"
                        Style="width: 100%; padding: 12px 16px; background: rgba(30,27,75,0.9); border: 1px solid rgba(255,255,255,0.15); border-radius: 10px; color: #fff; font-size: 0.97rem; outline: none;">
                        <asp:ListItem Value="96k">96k — Low</asp:ListItem>
                        <asp:ListItem Value="128k">128k — Standard</asp:ListItem>
                        <asp:ListItem Value="192k">192k — High</asp:ListItem>
                        <asp:ListItem Value="256k">256k — Very High</asp:ListItem>
                        <asp:ListItem Value="320k">320k — Maximum</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <asp:Button ID="btnCompress" runat="server" Text="⚡ START COMPRESSION"
                    CssClass="submit-btn" OnClick="btnCompress_Click"
                    OnClientClick="return startCompress();" />
            </div>

            <div class="progress-wrap" id="progressWrap">
                <p class="progress-label">🔄 Compressing videos, please wait...</p>
                <div class="progress-bar-bg">
                    <div class="progress-bar-fill" id="progressBar" style="width: 100%"></div>
                </div>
            </div>

            <div class="results-section" id="resultsSection" runat="server">
                <div class="card">
                    <h3>📊 Compression Summary</h3>
                    <div class="summary-grid">
                        <div class="summary-box">
                            <div class="val">
                                <asp:Literal ID="litTotalFiles" runat="server" />
                            </div>
                            <div class="lbl">Total Files</div>
                        </div>
                        <div class="summary-box">
                            <div class="val">
                                <asp:Literal ID="litOriginalSize" runat="server" />
                            </div>
                            <div class="lbl">Original Size</div>
                        </div>
                        <div class="summary-box">
                            <div class="val">
                                <asp:Literal ID="litCompressedSize" runat="server" />
                            </div>
                            <div class="lbl">Compressed Size</div>
                        </div>
                        <div class="summary-box">
                            <div class="val">
                                <asp:Literal ID="litSaved" runat="server" />
                            </div>
                            <div class="lbl">Space Saved</div>
                        </div>
                    </div>
                </div>

                <div class="card">
                    <h3>📋 File Details</h3>
                    <table>
                        <thead>
                            <tr>
                                <th>File Name</th>
                                <th>Original</th>
                                <th>Compressed</th>
                                <th>Saved</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <asp:Repeater ID="rptResults" runat="server">
                                <ItemTemplate>
                                    <tr>
                                        <td><%# Eval("FileName") %></td>
                                        <td><%# Eval("OriginalSizeMB") %> MB</td>
                                        <td><%# Eval("CompressedSizeMB") %> MB</td>
                                        <td><%# Eval("SavedMB") %> MB (<%# Eval("SavedPercent") %>%)</td>
                                        <td>
                                            <%# (bool)Eval("Success")
                                            ? "<span class='badge-ok'>✔ Done</span>"
                                            : "<span class='badge-err'>✘ Failed</span>" %>
                                        </td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <script src="https://code.jquery.com/jquery-3.7.0.min.js"></script>
        <script>
            $(document).ready(function () {
                var sec = $('#resultsSection');
                if (sec.length && sec.html().trim() !== '') {
                    sec.show();
                    $('#progressWrap').hide();
                }
            });

            function startCompress() {
                var input = $('#<%= txtInputDir.ClientID %>').val().trim();
                if (!input) {
                    alert('Please enter a folder path.');
                    return false;
                }
                $('#progressWrap').show();
                return true;
            }
        </script>
    </form>

    <!-- Help Modal -->
    <div id="helpModal" style="display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.7); z-index: 9999; justify-content: center; align-items: center; padding: 20px;">

        <div style="background: #1e1b4b; border: 1px solid rgba(167,139,250,0.3); border-radius: 20px; max-width: 580px; width: 100%; padding: 32px; position: relative; max-height: 85vh; overflow-y: auto;">

            <button onclick="$('#helpModal').fadeOut(200); return false;"
                style="position: absolute; top: 16px; right: 16px; background: rgba(255,255,255,0.1); border: none; color: #fff; border-radius: 50%; width: 32px; height: 32px; font-size: 1.1rem; cursor: pointer;">
                ✕
            </button>

            <h2 style="font-size: 1.3rem; font-weight: 800; color: #a78bfa; margin-bottom: 20px;">📖 Settings Guide
            </h2>

            <div style="background: rgba(52,211,153,0.08); border: 1px solid rgba(52,211,153,0.25); border-radius: 12px; padding: 16px 20px; margin-bottom: 24px;">
                <p style="color: #34d399; font-weight: 700; font-size: 0.9rem; margin-bottom: 12px;">
                    ✅ Recommended Settings (21MB → 5–10MB)
                </p>
                <div style="display: flex; flex-direction: column; gap: 8px;">
                    <div style="display: flex; justify-content: space-between; align-items: center; background: rgba(255,255,255,0.05); border-radius: 8px; padding: 10px 14px;">
                        <span style="color: #a0aec0; font-size: 0.88rem;">🎯 CRF Quality</span>
                        <span style="color: #fff; font-weight: 700; background: rgba(167,139,250,0.2); padding: 3px 12px; border-radius: 20px;">28</span>
                    </div>
                    <div style="display: flex; justify-content: space-between; align-items: center; background: rgba(255,255,255,0.05); border-radius: 8px; padding: 10px 14px;">
                        <span style="color: #a0aec0; font-size: 0.88rem;">⚙️ Preset</span>
                        <span style="color: #fff; font-weight: 700; background: rgba(167,139,250,0.2); padding: 3px 12px; border-radius: 20px;">slow</span>
                    </div>
                    <div style="display: flex; justify-content: space-between; align-items: center; background: rgba(255,255,255,0.05); border-radius: 8px; padding: 10px 14px;">
                        <span style="color: #a0aec0; font-size: 0.88rem;">🔊 Audio Bitrate</span>
                        <span style="color: #fff; font-weight: 700; background: rgba(167,139,250,0.2); padding: 3px 12px; border-radius: 20px;">96k</span>
                    </div>
                </div>
            </div>

            <div style="margin-bottom: 20px;">
                <p style="color: #e2e8f0; font-weight: 700; font-size: 0.92rem; margin-bottom: 10px;">
                    🎯 CRF Quality (0–51)
                </p>
                <div style="display: flex; flex-direction: column; gap: 6px;">
                    <div style="display: flex; align-items: center; gap: 10px; font-size: 0.83rem;">
                        <span style="background: rgba(96,165,250,0.2); color: #60a5fa; padding: 2px 10px; border-radius: 20px; min-width: 36px; text-align: center;">18</span>
                        <span style="color: #a0aec0;">Almost lossless — huge file size</span>
                    </div>
                    <div style="display: flex; align-items: center; gap: 10px; font-size: 0.83rem;">
                        <span style="background: rgba(96,165,250,0.2); color: #60a5fa; padding: 2px 10px; border-radius: 20px; min-width: 36px; text-align: center;">23</span>
                        <span style="color: #a0aec0;">Default — balanced quality and size</span>
                    </div>
                    <div style="display: flex; align-items: center; gap: 10px; font-size: 0.83rem;">
                        <span style="background: rgba(52,211,153,0.2); color: #34d399; padding: 2px 10px; border-radius: 20px; min-width: 36px; text-align: center;">28</span>
                        <span style="color: #fff; font-weight: 600;">Good quality, much smaller ✅ Recommended</span>
                    </div>
                    <div style="display: flex; align-items: center; gap: 10px; font-size: 0.83rem;">
                        <span style="background: rgba(252,129,74,0.2); color: #fc814a; padding: 2px 10px; border-radius: 20px; min-width: 36px; text-align: center;">32</span>
                        <span style="color: #a0aec0;">Noticeable quality loss</span>
                    </div>
                    <div style="display: flex; align-items: center; gap: 10px; font-size: 0.83rem;">
                        <span style="background: rgba(252,129,74,0.2); color: #fc814a; padding: 2px 10px; border-radius: 20px; min-width: 36px; text-align: center;">51</span>
                        <span style="color: #a0aec0;">Worst quality — smallest file</span>
                    </div>
                </div>
            </div>

            <div style="margin-bottom: 20px;">
                <p style="color: #e2e8f0; font-weight: 700; font-size: 0.92rem; margin-bottom: 10px;">
                    ⚙️ Preset
                </p>
                <div style="display: flex; flex-direction: column; gap: 6px;">
                    <div style="display: flex; align-items: center; gap: 10px; font-size: 0.83rem;">
                        <span style="background: rgba(96,165,250,0.2); color: #60a5fa; padding: 2px 10px; border-radius: 20px; min-width: 80px; text-align: center;">ultrafast</span>
                        <span style="color: #a0aec0;">Very fast but bigger file size</span>
                    </div>
                    <div style="display: flex; align-items: center; gap: 10px; font-size: 0.83rem;">
                        <span style="background: rgba(96,165,250,0.2); color: #60a5fa; padding: 2px 10px; border-radius: 20px; min-width: 80px; text-align: center;">fast</span>
                        <span style="color: #a0aec0;">Balanced speed and size</span>
                    </div>
                    <div style="display: flex; align-items: center; gap: 10px; font-size: 0.83rem;">
                        <span style="background: rgba(52,211,153,0.2); color: #34d399; padding: 2px 10px; border-radius: 20px; min-width: 80px; text-align: center;">slow</span>
                        <span style="color: #fff; font-weight: 600;">Smaller file, great quality ✅ Recommended</span>
                    </div>
                    <div style="display: flex; align-items: center; gap: 10px; font-size: 0.83rem;">
                        <span style="background: rgba(96,165,250,0.2); color: #60a5fa; padding: 2px 10px; border-radius: 20px; min-width: 80px; text-align: center;">veryslow</span>
                        <span style="color: #a0aec0;">Tiniest file but takes very long</span>
                    </div>
                </div>
            </div>

            <div style="margin-bottom: 24px;">
                <p style="color: #e2e8f0; font-weight: 700; font-size: 0.92rem; margin-bottom: 10px;">
                    🔊 Audio Bitrate
                </p>
                <div style="display: flex; flex-direction: column; gap: 6px;">
                    <div style="display: flex; align-items: center; gap: 10px; font-size: 0.83rem;">
                        <span style="background: rgba(52,211,153,0.2); color: #34d399; padding: 2px 10px; border-radius: 20px; min-width: 50px; text-align: center;">96k</span>
                        <span style="color: #fff; font-weight: 600;">Clear audio, saves space ✅ Recommended</span>
                    </div>
                    <div style="display: flex; align-items: center; gap: 10px; font-size: 0.83rem;">
                        <span style="background: rgba(96,165,250,0.2); color: #60a5fa; padding: 2px 10px; border-radius: 20px; min-width: 50px; text-align: center;">128k</span>
                        <span style="color: #a0aec0;">Standard quality audio</span>
                    </div>
                    <div style="display: flex; align-items: center; gap: 10px; font-size: 0.83rem;">
                        <span style="background: rgba(96,165,250,0.2); color: #60a5fa; padding: 2px 10px; border-radius: 20px; min-width: 50px; text-align: center;">320k</span>
                        <span style="color: #a0aec0;">High quality but wastes space</span>
                    </div>
                </div>
            </div>

            <button onclick="$('#helpModal').fadeOut(200); return false;"
                style="width: 100%; padding: 12px; background: linear-gradient(135deg,#a78bfa,#7c3aed); border: none; border-radius: 10px; color: #fff; font-weight: 700; font-size: 0.95rem; cursor: pointer;">
                Got it! ✓
            </button>
        </div>
    </div>

</body>
</html>