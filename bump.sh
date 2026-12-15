#!/bin/sh
# 推上線前執行：幫 style.css / app.js / config.js 加上新版本號，讓瀏覽器一定抓新檔
v=$(date +%Y%m%d%H%M%S)
sed -i '' -E "s#(style\.css|app\.js|config\.js)(\?v=[0-9]+)?\"#\1?v=$v\"#g" index.html
echo "version $v"
