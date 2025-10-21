FROM ruby:3.1.7

# 必要なパッケージをインストール
RUN apt-get update -qq && \
    apt-get install -y \
    build-essential \
    libpq-dev \
    nodejs \
    npm \
    postgresql-client \
    && rm -rf /var/lib/apt/lists/*

# Yarnをインストール
RUN npm install --global yarn

# 作業ディレクトリを設定
WORKDIR /app

# Gemfileをコピー
COPY Gemfile ./

# Gemfile.lockがある場合のみコピー
RUN if [ -f "Gemfile.lock" ]; then cp Gemfile.lock ./; fi

# Gemをインストール
RUN bundle install

# アプリケーションコードをコピー
COPY . .

# ポートを公開
EXPOSE 3000

# サーバーを起動
CMD ["rails", "server", "-b", "0.0.0.0"]
