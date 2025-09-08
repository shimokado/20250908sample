このリポジトリを Azure の既存の Linux Web App (`20250908sample`) にデプロイする手順

前提
- Azure CLI がインストールされ、`az` コマンドが使えること
- 必要に応じて `az login` ができること
- このプロジェクトのルートに `server.js` と `package.json` があること

使い方

PowerShell で次を実行:

```powershell
# デフォルト引数を使う（リソースグループ shimokado-private、アプリ名 20250908sample）
.\deploy.ps1

# Node ランタイムバージョンを明示的に設定したい場合
.\deploy.ps1 -setLinuxFxVersion

# カスタム引数例
.\deploy.ps1 -resourceGroup "my-rg" -appName "my-app" -zipName "release.zip"
```

動作確認
- デプロイ後に https://20250908sample.azurewebsites.net/ にアクセスして `/` が Hello!World!! を返すことを確認
- https://20250908sample.azurewebsites.net/data で data.txt の内容が HTML で表示されることを確認

注意事項
- `node_modules` はデフォルトでデプロイパッケージに含めません。ビルドが必要な場合は、App Service のデプロイ後に `npm install` を実行するか、事前にビルド成果物を含めて zip パッケージを作成してください。
