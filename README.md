# 泰語逐句逐詞學習

GitHub Pages 靜態網站。頁面以瀏覽器載入你選取或貼上的 Markdown；逐字稿不會自動公開或上傳。

## 發佈到 GitHub Pages

1. 將這個資料夾推送到 GitHub repository 的 `main` 或 `master` 分支。
2. 在 repository 的 **Settings → Pages → Build and deployment**，將 **Source** 設成 **GitHub Actions**。
3. 推送後，查看 **Actions** 工作流程完成狀態；網站網址會顯示在 **Settings → Pages**。

`.github/workflows/pages.yml` 會自動只部署 `index.html`。如果希望網站內可直接選取 Markdown 檔，使用者可在頁面選擇本機檔案，或貼上 Markdown。

## 本機使用

執行 `啟動學習頁.bat`，由 `http://127.0.0.1:8000` 開啟，避免以 `file://` 載入 YouTube 時的來源錯誤。
