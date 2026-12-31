# 泰語逐句逐詞學習

這是一個可部署到 GitHub Pages 的靜態網站，讓你在同一頁選擇 AI 服務、輸入 API token、貼上或上傳字幕、依照 `thai-subtitle-word-study/SKILL.md` 生成 Markdown，並直接載入逐句學習閱讀器。

## 使用方式

1. 在頁面選擇 OpenAI、Claude（Anthropic）、Google AI Studio（Gemini）或 Mercury（Inception Labs），輸入自己的 API token，再從模型下拉選單挑選模型。Gemini 使用 Interactions API，目前選單提供 `gemini-3.8-flash`。
2. 貼上字幕，或選擇 `.vtt`、`.srt`、`.txt` 檔案。較長字幕會在瀏覽器依字幕段落分批處理，完成後合併並重新編排連續句號。
3. 按「生成並整理學習筆記」，等待 AI 依技能文件完成逐句翻譯與詞表。分批處理可以降低單次請求過長造成截斷的機率；若 Gemini 模型本身繁忙，仍可能需要稍後再試。
4. 按「下載 .md」保存筆記，或按「用本頁開始學習」進入逐句閱讀器。中文翻譯在閱讀器中點開才會顯示。

## Token 與資料

網站不會把 token 寫入儲存空間。Token 和字幕會由目前瀏覽器直接傳送到你選擇的 AI 服務商以處理生成；請只使用你信任的裝置與 API token。此純靜態網站不提供伺服器端代理。Claude、Mercury 或其他服務的瀏覽器請求可能受服務商 CORS 設定限制；若連線被瀏覽器阻擋，請查看頁面錯誤訊息或改用其他服務。Mercury 透過 Inception Labs 的 OpenAI 相容 API 呼叫，目前選單提供 `mercury-coder-small`。

## 部署到 GitHub Pages

1. 將資料夾推送到 repository 的 `main` 或 `master` 分支。
2. 在 repository 的 **Settings → Pages → Build and deployment** 將 **Source** 設為 **GitHub Actions**。
3. 到 **Actions** 確認部署工作流程完成，再從 **Settings → Pages** 開啟網站。

`.github/workflows/pages.yml` 會部署 `index.html` 及供頁面讀取的 `thai-subtitle-word-study/SKILL.md`。

## 本機使用

執行 `啟動學習頁.bat`，再以 `http://127.0.0.1:8000` 開啟，避免 `file://` 的來源限制。
