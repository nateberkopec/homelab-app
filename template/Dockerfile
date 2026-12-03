# syntax=docker/dockerfile:1

FROM ruby:4.0-slim

RUN apt-get update && apt-get install -y --no-install-recommends build-essential \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY Gemfile Gemfile.lock ./
RUN bundle config set --local deployment true \
    && bundle config set --local without development \
    && bundle install --jobs 4 --retry 3 \
    && rm -rf /usr/local/bundle/cache

COPY . .

RUN useradd --uid 1000 --create-home appuser && mkdir -p /data && chown -R appuser:appuser /app /data

USER appuser

ENV RACK_ENV=production

EXPOSE 8080

CMD ["bundle", "exec", "puma", "-b", "tcp://0.0.0.0:8080", "-t", "2:8", "config.ru"]
