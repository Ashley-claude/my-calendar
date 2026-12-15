#!/bin/sh
# 推上線前執行：
# 1. 幫 style.css / app.js / config.js 加上新版本號，讓瀏覽器一定抓新檔
# 2. 由 index.html 產生「今日小視窗」today.html（兩頁永遠同步）
cd "$(dirname "$0")"
v=$(date +%Y%m%d%H%M%S)
sed -i '' -E "s#(style\.css|app\.js|config\.js)(\?v=[0-9]+)?\"#\1?v=$v\"#g" index.html
sed -e 's#<body>#<body class="widget">#' \
    -e 's#href="manifest.webmanifest"#href="today.webmanifest"#' \
    -e 's#href="apple-touch-icon.png"#href="today-apple-touch.png"#' \
    -e 's#href="icon.svg" type="image/svg+xml"#href="today-icon.svg" type="image/svg+xml"#' \
    -e 's#<title>我的日曆</title>#<title>Today</title>#' \
    -e 's#content="我的日曆">#content="Today">#' \
    index.html > today.html
echo "version $v"
