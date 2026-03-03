<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ImageCompress.aspx.cs"
    Inherits="MediaCompressor.Compressor.ImageCompress" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Image Compressor — MediaCompressor</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #0f2027, #203a43, #2c5364);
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
            color: #34d399;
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
                background: linear-gradient(90deg, #34d399, #60a5fa);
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
                border-left: 3px solid #34d399;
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

        .hint {
            font-size: 0.8rem;
            color: #718096;
            margin-top: 5px;
        }

        .quality-wrap {
            display: flex;
            align-items: center;
            gap: 16px;
            margin-top: 8px;
        }

        input[type="range"] {
            flex: 1;
            accent-color: #34d399;
            height: 6px;
        }

        .quality-val {
            font-size: 1.3rem;
            font-weight: 800;
            color: #34d399;
            min-width: 45px;
            text-align: center;
        }

        .submit-btn {
            width: 100%;
            padding: 15px;
            background: linear-gradient(135deg, #34d399, #059669);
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
            background: linear-gradient(90deg, #34d399, #60a5fa);
            border-radius: 50px;
            width: 100%;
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
                background: linear-gradient(90deg, #34d399, #60a5fa);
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
            background: rgba(52,211,153,0.12);
        }

        th {
            padding: 12px 14px;
            text-align: left;
            font-size: 0.78rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            color: #34d399;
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
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="top-nav">
                <a class="back-btn" href="Default.aspx">← Back to Home</a>
            </div>

            <div class="page-header" style="position: relative;">
                <h1>🖼️ Image Compressor</h1>
                <p>Enter the folder path containing your images — all files will be compressed in bulk.</p>
                <button onclick="$('#helpModal').fadeIn(200); return false;"
                    style="position: absolute; top: 0; right: 0; background: rgba(52,211,153,0.2); border: 1px solid #34d399; color: #34d399; border-radius: 50%; width: 36px; height: 36px; font-size: 1rem; font-weight: 800; cursor: pointer;">
                    ?
                </button>
            </div>

            <div class="err-msg" id="errBox" runat="server"></div>

            <div class="card">
                <h3>⚙️ Compression Settings</h3>

                <div class="form-group">
                    <label>📁 Input Folder Path</label>
                    <asp:TextBox ID="txtInputDir" runat="server" placeholder="e.g. F:\Photos"
                        Style="width: 100%; padding: 12px 16px; background: rgba(255,255,255,0.08); border: 1px solid rgba(255,255,255,0.15); border-radius: 10px; color: #fff; font-size: 0.97rem; outline: none;" />
                    <p class="hint">A <strong>Compressed_Images</strong> subfolder will be created automatically.</p>
                </div>

                <div class="form-group">
                    <label>Image Quality (1–100)</label>
                    <div class="quality-wrap">
                        <input type="range" id="qualitySlider" min="1" max="100" value="80"
                            oninput="document.getElementById('qualityVal').innerText = this.value;
                                 document.getElementById('<%= hidQuality.ClientID %>').value = this.value;" />
                        <div class="quality-val" id="qualityVal">80</div>
                    </div>
                    <p class="hint">75–85 gives the best size/quality balance. PNG files are converted to JPEG.</p>
                    <asp:HiddenField ID="hidQuality" runat="server" Value="80" />
                </div>

                <asp:Button ID="btnCompress" runat="server" Text="⚡ START COMPRESSION"
                    CssClass="submit-btn" OnClick="btnCompress_Click"
                    OnClientClick="return startCompress();" />
            </div>

            <div class="progress-wrap" id="progressWrap">
                <p class="progress-label">🔄 Compressing images, please wait...</p>
                <div class="progress-bar-bg">
                    <div class="progress-bar-fill"></div>
                </div>
            </div>

            <div class="results-section" id="resultsSection" runat="server">
                <div class="card">
                    <h3 style="display: flex; justify-content: space-between; align-items: center;">
                        <span>📊 Compression Summary</span>
                        <button onclick="resetPage(); return false;"
                            style="background: rgba(252,129,74,0.15); border: 1px solid rgba(252,129,74,0.3); color: #fc814a; border-radius: 8px; padding: 6px 16px; font-size: 0.82rem; font-weight: 700; cursor: pointer;">
                            🔄 Reset
                        </button>
                    </h3>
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
                $('#qualitySlider').on('input', function () {
                    $('#qualityVal').text($(this).val());
                    $('#<%= hidQuality.ClientID %>').val($(this).val());
                });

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

            function resetPage() {
                $('#<%= txtInputDir.ClientID %>').val('');

                $('#resultsSection').hide();
                $('#progressWrap').hide();
                $('#errBox').hide();

                $('#<%= btnCompress.ClientID %>').prop('disabled', false).val('⚡ START COMPRESSION');

                window.scrollTo({ top: 0, behavior: 'smooth' });
            }
        </script>



        <!-- Help Modal -->
        <div id="helpModal" style="display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.7); z-index: 9999; padding: 20px;">

            <div style="background: #0d2137; border: 1px solid rgba(52,211,153,0.3); border-radius: 20px; max-width: 580px; width: 100%; padding: 32px; position: relative; max-height: 85vh; overflow-y: auto; margin: 40px auto;">

                <button onclick="$('#helpModal').fadeOut(200); return false;"
                    style="position: absolute; top: 16px; right: 16px; background: rgba(255,255,255,0.1); border: none; color: #fff; border-radius: 50%; width: 32px; height: 32px; font-size: 1.1rem; cursor: pointer;">
                    ✕
                </button>

                <h2 style="font-size: 1.3rem; font-weight: 800; color: #34d399; margin-bottom: 20px;">📖 Image Settings Guide
                </h2>

                <div style="background: rgba(52,211,153,0.08); border: 1px solid rgba(52,211,153,0.25); border-radius: 12px; padding: 16px 20px; margin-bottom: 24px;">
                    <p style="color: #34d399; font-weight: 700; font-size: 0.9rem; margin-bottom: 12px;">
                        ✅ Recommended Settings (Best Quality + Smallest Size)
                    </p>
                    <div style="display: flex; flex-direction: column; gap: 8px;">
                        <div style="display: flex; justify-content: space-between; align-items: center; background: rgba(255,255,255,0.05); border-radius: 8px; padding: 10px 14px;">
                            <span style="color: #a0aec0; font-size: 0.88rem;">🎯 Image Quality</span>
                            <span style="color: #fff; font-weight: 700; background: rgba(52,211,153,0.2); padding: 3px 12px; border-radius: 20px;">80</span>
                        </div>
                        <div style="display: flex; justify-content: space-between; align-items: center; background: rgba(255,255,255,0.05); border-radius: 8px; padding: 10px 14px;">
                            <span style="color: #a0aec0; font-size: 0.88rem;">📁 PNG Files</span>
                            <span style="color: #fff; font-weight: 700; background: rgba(52,211,153,0.2); padding: 3px 12px; border-radius: 20px;">Auto → JPEG</span>
                        </div>
                        <div style="display: flex; justify-content: space-between; align-items: center; background: rgba(255,255,255,0.05); border-radius: 8px; padding: 10px 14px;">
                            <span style="color: #a0aec0; font-size: 0.88rem;">📁 JPG / BMP / WebP</span>
                            <span style="color: #fff; font-weight: 700; background: rgba(52,211,153,0.2); padding: 3px 12px; border-radius: 20px;">Compressed JPEG</span>
                        </div>
                    </div>
                </div>

                <div style="margin-bottom: 20px;">
                    <p style="color: #e2e8f0; font-weight: 700; font-size: 0.92rem; margin-bottom: 10px;">
                        🎯 Image Quality (1–100)
                    </p>
                    <div style="display: flex; flex-direction: column; gap: 6px;">
                        <div style="display: flex; align-items: center; gap: 10px; font-size: 0.83rem;">
                            <span style="background: rgba(252,129,74,0.2); color: #fc814a; padding: 2px 10px; border-radius: 20px; min-width: 50px; text-align: center;">1–40</span>
                            <span style="color: #a0aec0;">Very low quality — very small file</span>
                        </div>
                        <div style="display: flex; align-items: center; gap: 10px; font-size: 0.83rem;">
                            <span style="background: rgba(96,165,250,0.2); color: #60a5fa; padding: 2px 10px; border-radius: 20px; min-width: 50px; text-align: center;">50–70</span>
                            <span style="color: #a0aec0;">Medium quality — good size reduction</span>
                        </div>
                        <div style="display: flex; align-items: center; gap: 10px; font-size: 0.83rem;">
                            <span style="background: rgba(52,211,153,0.2); color: #34d399; padding: 2px 10px; border-radius: 20px; min-width: 50px; text-align: center;">75–85</span>
                            <span style="color: #fff; font-weight: 600;">Best quality + size balance ✅ Recommended</span>
                        </div>
                        <div style="display: flex; align-items: center; gap: 10px; font-size: 0.83rem;">
                            <span style="background: rgba(96,165,250,0.2); color: #60a5fa; padding: 2px 10px; border-radius: 20px; min-width: 50px; text-align: center;">90–95</span>
                            <span style="color: #a0aec0;">High quality — less size reduction</span>
                        </div>
                        <div style="display: flex; align-items: center; gap: 10px; font-size: 0.83rem;">
                            <span style="background: rgba(96,165,250,0.2); color: #60a5fa; padding: 2px 10px; border-radius: 20px; min-width: 50px; text-align: center;">100</span>
                            <span style="color: #a0aec0;">Original quality — almost no size reduction</span>
                        </div>
                    </div>
                </div>

                <div style="margin-bottom: 24px;">
                    <p style="color: #e2e8f0; font-weight: 700; font-size: 0.92rem; margin-bottom: 10px;">
                        📁 How File Formats Are Handled
                    </p>
                    <div style="display: flex; flex-direction: column; gap: 6px;">
                        <div style="display: flex; align-items: center; gap: 10px; font-size: 0.83rem;">
                            <span style="background: rgba(52,211,153,0.2); color: #34d399; padding: 2px 10px; border-radius: 20px; min-width: 60px; text-align: center;">JPG</span>
                            <span style="color: #a0aec0;">Compressed with selected quality</span>
                        </div>
                        <div style="display: flex; align-items: center; gap: 10px; font-size: 0.83rem;">
                            <span style="background: rgba(167,139,250,0.2); color: #a78bfa; padding: 2px 10px; border-radius: 20px; min-width: 60px; text-align: center;">PNG</span>
                            <span style="color: #a0aec0;">Converted to JPG — huge size reduction</span>
                        </div>
                        <div style="display: flex; align-items: center; gap: 10px; font-size: 0.83rem;">
                            <span style="background: rgba(96,165,250,0.2); color: #60a5fa; padding: 2px 10px; border-radius: 20px; min-width: 60px; text-align: center;">BMP</span>
                            <span style="color: #a0aec0;">Converted to JPG — massive size reduction</span>
                        </div>
                        <div style="display: flex; align-items: center; gap: 10px; font-size: 0.83rem;">
                            <span style="background: rgba(96,165,250,0.2); color: #60a5fa; padding: 2px 10px; border-radius: 20px; min-width: 60px; text-align: center;">WebP</span>
                            <span style="color: #a0aec0;">Converted to JPG and compressed</span>
                        </div>
                    </div>
                </div>

                <div style="background: rgba(167,139,250,0.08); border: 1px solid rgba(167,139,250,0.2); border-radius: 12px; padding: 16px 20px; margin-bottom: 24px;">
                    <p style="color: #a78bfa; font-weight: 700; font-size: 0.88rem; margin-bottom: 12px;">
                        💡 Expected Results by Quality Value
                    </p>
                    <div style="display: flex; flex-direction: column; gap: 6px; font-size: 0.83rem;">

                        <div style="display: flex; gap: 8px; padding: 6px 10px;">
                            <span style="color: #718096; min-width: 70px;">Quality</span>
                            <span style="color: #718096; min-width: 110px;">Expected Size</span>
                            <span style="color: #718096;">Clarity</span>
                        </div>

                        <div style="display: flex; gap: 8px; align-items: center; background: rgba(255,255,255,0.04); border-radius: 8px; padding: 8px 10px;">
                            <span style="background: rgba(96,165,250,0.2); color: #60a5fa; padding: 2px 8px; border-radius: 20px; min-width: 70px; text-align: center; font-weight: 700;">90</span>
                            <span style="color: #a0aec0; min-width: 110px;">~320 KB</span>
                            <span style="color: #a0aec0;">Almost original</span>
                        </div>

                        <div style="display: flex; gap: 8px; align-items: center; background: rgba(255,255,255,0.04); border-radius: 8px; padding: 8px 10px;">
                            <span style="background: rgba(96,165,250,0.2); color: #60a5fa; padding: 2px 8px; border-radius: 20px; min-width: 70px; text-align: center; font-weight: 700;">80</span>
                            <span style="color: #a0aec0; min-width: 110px;">~280 KB</span>
                            <span style="color: #a0aec0;">Very clean</span>
                        </div>

                        <div style="display: flex; gap: 8px; align-items: center; background: rgba(52,211,153,0.08); border: 1px solid rgba(52,211,153,0.25); border-radius: 8px; padding: 8px 10px;">
                            <span style="background: rgba(52,211,153,0.2); color: #34d399; padding: 2px 8px; border-radius: 20px; min-width: 70px; text-align: center; font-weight: 700;">75</span>
                            <span style="color: #fff; min-width: 110px; font-weight: 600;">~220–260 KB</span>
                            <span style="color: #34d399; font-weight: 700;">Clean ✅ Recommended</span>
                        </div>

                        <div style="display: flex; gap: 8px; align-items: center; background: rgba(255,255,255,0.04); border-radius: 8px; padding: 8px 10px;">
                            <span style="background: rgba(96,165,250,0.2); color: #60a5fa; padding: 2px 8px; border-radius: 20px; min-width: 70px; text-align: center; font-weight: 700;">60</span>
                            <span style="color: #a0aec0; min-width: 110px;">~130–160 KB</span>
                            <span style="color: #a0aec0;">Good clarity</span>
                        </div>

                        <div style="display: flex; gap: 8px; align-items: center; background: rgba(255,255,255,0.04); border-radius: 8px; padding: 8px 10px;">
                            <span style="background: rgba(96,165,250,0.2); color: #60a5fa; padding: 2px 8px; border-radius: 20px; min-width: 70px; text-align: center; font-weight: 700;">50</span>
                            <span style="color: #a0aec0; min-width: 110px;">~90–110 KB</span>
                            <span style="color: #a0aec0;">Decent clarity</span>
                        </div>

                        <div style="display: flex; gap: 8px; align-items: center; background: rgba(255,255,255,0.04); border-radius: 8px; padding: 8px 10px;">
                            <span style="background: rgba(252,129,74,0.2); color: #fc814a; padding: 2px 8px; border-radius: 20px; min-width: 70px; text-align: center; font-weight: 700;">40</span>
                            <span style="color: #a0aec0; min-width: 110px;">~70–90 KB</span>
                            <span style="color: #fc814a;">Slightly blurry</span>
                        </div>

                    </div>

                    <div style="margin-top: 14px; padding: 10px 14px; background: rgba(255,255,255,0.04); border-radius: 8px;">
                        <p style="font-size: 0.8rem; color: #a78bfa; font-weight: 700; margin-bottom: 4px;">
                            💡 Pro Tip
                        </p>
                        <p style="font-size: 0.78rem; color: #718096; line-height: 1.5;">
                            Start with <strong style="color: #fff;">75</strong> for best clarity.
            If still too big, try <strong style="color: #fff;">60</strong>.
            Values below <strong style="color: #fc814a;">40</strong> will look blurry.
                        </p>
                    </div>
                </div>

                <button onclick="$('#helpModal').fadeOut(200); return false;"
                    style="width: 100%; padding: 12px; background: linear-gradient(135deg,#34d399,#059669); border: none; border-radius: 10px; color: #fff; font-weight: 700; font-size: 0.95rem; cursor: pointer;">
                    Got it! ✓
                </button>
            </div>
        </div>


    </form>
</body>
</html>
