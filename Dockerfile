# ベースイメージとしてRubyを使用
FROM ruby:3.3.8-slim

# 作業ディレクトリを設定
WORKDIR /rails

# 必要なパッケージをインストール
RUN apt-get update -qq && \
    apt-get install --no-install-recommends -y \
    build-essential \
    git \
    libpq-dev \
    libyaml-dev \  
    pkg-config && \
    rm -rf /var/lib/apt/lists/*

# GemfileとGemfile.lockをコピー
COPY Gemfile Gemfile.lock ./

# 必要なGemをインストール
RUN bundle install --jobs=4 --retry=3

# アプリケーションコードをコピー
COPY . .

# ポートを指定
EXPOSE 3000

# サーバーを起動
CMD ["rails", "server", "-b", "0.0.0.0"]