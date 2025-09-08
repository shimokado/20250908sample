# Azure Node.js Data Display Sample

このリポジトリは、`data.txt` の内容を表示する簡単な Node.js Web アプリのサンプルです。初心者向けに Azure Web App へデプロイする手順もまとめています。

## ファイル
- `server.js` - Express を使ったシンプルなサーバー。`/` にアクセスすると `data.txt` の内容を表示します。
- `data.txt` - 表示するテキストファイル。
- `package.json` - 依存関係と start スクリプト。

## ローカルで動かす
1. Node.js をインストール（推奨: LTS, >=14）。
2. 依存をインストール:

```powershell
npm install
```

3. サーバー起動:

```powershell
npm start
```

4. ブラウザで http://localhost:3000 を開くと `data.txt` の中身が見えます。

## Azure Web App にデプロイする手順（概要）
下記は基本的な手順です。事前に Azure アカウントと Azure CLI (`az`) を用意してください。

1. リソースグループ作成:

```powershell
az group create --name MyResourceGroup --location japaneast
```

2. App Service プラン作成:

```powershell
az appservice plan create --name MyPlan --resource-group MyResourceGroup --sku B1 --is-linux false
```

3. Web App 作成（Windows Node の場合）:

```powershell
az webapp create --resource-group MyResourceGroup --plan MyPlan --name <your-app-name> --runtime "NODE|18-lts"
```

4. ローカルからデプロイ（zip deploy）:

```powershell
# アプリのあるフォルダで
Compress-Archive -Path * -DestinationPath release.zip
az webapp deployment source config-zip --resource-group MyResourceGroup --name <your-app-name> --src release.zip
```

5. デプロイ後、ブラウザで https://<your-app-name>.azurewebsites.net を開きます。

## 注意点 / ベストプラクティス
- `PORT` 環境変数を利用すること（`server.js` は対応済み）。
- 本番では `data.txt` を Azure Storage などに移すことを検討。
- Node のバージョンは `engines` に書くと Azure が参照します。

---
