# github-copilot-cli-podman

このリポジトリは、GitHub Copilot CLI、Jujutsu `jj-cli`、Ruby を Docker または Podman コンテナ内で安全かつ簡単に実行するためのセットアップを提供します。ホストシステムを汚すことなく、隔離された環境でこれらのツールの全機能を利用できます。

## 特徴

- **隔離された環境**: GitHub Copilot CLI、Jujutsu (`jj-cli`)、Ruby、およびそれらの依存関係（Deno、Cargo）をコンテナ内にカプセル化します。
- **ポータビリティ**: Docker や Podman を使用して、どのマシンでも簡単にセットアップを複製できます。
- **Makefile の統合**: 統合された `Makefile` を使用して、Docker または Podman のいずれかを使ってシームレスにコンテナのビルド、起動、停止、アクセスを行うことができます。

## 前提条件

- [Docker](https://docs.docker.com/get-docker/) (`docker compose` を含む) または [Podman](https://podman.io/) (`podman-compose` を含む)
- `make` ユーティリティ

## クイックスタート

1. このリポジトリをクローンして、ディレクトリに移動します。
   ```bash
   git clone https://gitlab.com/InfiniteNanobot/github-copilot-cli-podman.git
   cd github-copilot-cli-podman
   ```

2. コンテナをバックグラウンドで起動します。`Makefile` はコンテナランタイムを自動的に検出しますが、必要に応じて `CONTAINER_RUNTIME=podman` または `CONTAINER_RUNTIME=docker` を使用して上書きできます。
   ```bash
   make up
   ```

3. コンテナ内でシェルを開き、必要なCLIが正しく動作しているか確認します。
   ```bash
   make shell
   ```
   コンテナ内に入ったら、インストールされたツールのバージョンを確認できます。
   ```bash
   copilot --version
   jj --version
   ruby --version
   ```

4. コンテナ内で GitHub Copilot CLI のインタラクティブモードを起動できます。
   ```bash
   copilot
   ```

## 使用方法

### コンテナのライフサイクル管理

イメージをビルドするには:
```bash
make build
```

コンテナを起動するには:
```bash
make up
```

コンテナを停止するには:
```bash
make down
```

### シェルへのアクセス

直接コマンドを実行したり、環境を操作したりするには:
```bash
make shell
```

### ログの表示

```bash
make logs
```

### トラブルシューティングとクリーンアップ

コンテナとイメージを完全にクリーンアップしたい場合は:
```bash
make clean
```
そして、使用されていないリソースを削除するには:
```bash
make prune
```

## カスタマイズと開発

`Containerfile` を編集することで、Deno のバージョン（`DENO_VERSION` 経由）、Ruby のバージョン（`RUBY_VERSION` 経由）を変更したり、インストールするツールを調整したりできます。GitHub Copilot CLI のアップグレードやダウングレードを行うには、`COPILOT_CLI_VERSION` のビルド引数を変更します。
