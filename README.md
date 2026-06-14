# Terraformを利用し、DockerとNginxで独自コンテナイメージのデプロイ

本リポジトリは、TerraformのDocker Providerを利用して、独自のWebアプリケーション（Nginxベースのカスタムコンテナ）を自動構築するIaCプロジェクトです。

## 概要
南魚沼の地方創生サウナプロジェクトのランディングページ（LP）を配信するWebサーバーを構築します。デフォルトのNginxイメージを使用するのではなく、Dockerfileを用いて独自イメージをビルドし、セキュリティ設定とWebコンテンツをあらかじめ組み込んでいます。

## 実行手順
前提条件: ローカル環境に Terraform および Docker Engine (Docker Desktop) がインストールされ、起動していること。

1. リポジトリのクローンとディレクトリへの移動
   ```bash
   git clone <このリポジトリのURL>
   cd <クローンしたディレクトリ>
   ```
2. Terraformの初期化（プロバイダのダウンロード）
   ```bash
   terraform init
   ```
3. 実行計画の確認
   ```bash
   terraform plan
   ```
4. インフラの構築（独自イメージのビルドとコンテナ起動）
   ```bash
   terraform apply
   ```
   ※プロンプトが表示されたら yes を入力

## 動作確認方法
1. terraform apply が成功すると、ターミナルに nginx_url (例: http://localhost:8000) が出力されます。

2. ブラウザで上記のURLにアクセスし、「MINAMIUONUMA NATURE SAUNA」のランディングページが正常に表示されることを確認します。

3. （オプション）ターミナルから curl -I http://localhost:8000 を実行し、HTTPレスポンスヘッダーにおいてNginxのバージョンが非表示になっていること、及びセキュリティヘッダーが付与されていることを確認します。

## クリーンアップ手順
検証が終了したら、以下のコマンドで全リソースを削除します。
   ```bash
   terraform destroy
   ```
   ※プロンプトが表示されたら yes を入力

## 工夫した点
- 独自コンテナイメージのビルド: docker_image リソースの build ブロックを使用し、Terraformの実行時にDockerfileから自動でカスタムイメージを作成するようにしました。

- セキュリティの強化: default.conf を自作してコンテナに組み込み、server_tokens off によるバージョン情報の隠蔽や、X-Frame-Options などのセキュリティヘッダーを追加しています。また、隠しファイルへのアクセス拒否も設定し、堅牢なサーバー構成にしました。

- データ永続化（Volume）の適切な分離: コンテナ内の /var/log/nginx をDocker Volumeにマウントし、コンテナを再作成してもアクセスログ等の監査データが永続化されるように設計しました。

- コードの整理と再利用性: variables.tf と outputs.tf を適切に分割し、variables.tf には validation を用いてポート番号などの入力値制限を設けることで、エラーを未然に防ぐ構成にしています。