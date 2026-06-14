# 公式のNginxイメージをベースにする
FROM nginx:latest

# ローカルのHTMLフォルダをコンテナ内の公開用フォルダにコピーして焼き込む
COPY ./html/ /usr/share/nginx/html/

# 自作したセキュアな設定ファイルで、デフォルトの設定を上書き
COPY default.conf /etc/nginx/conf.d/default.conf
