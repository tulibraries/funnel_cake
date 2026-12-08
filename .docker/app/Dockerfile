# Allow base image override
ARG BASE_IMAGE="harbor.k8s.temple.edu/library/ruby:4.0-alpine"

# hadolint ignore=DL3006,DL3026
FROM "${BASE_IMAGE}"

WORKDIR /app

COPY . .

USER 0

# gcompat is required for m1 build.
RUN apk add -U --no-cache \
      bash=5.3.9-r2 \
      gcompat=1.1.0-r5 \
      libxslt=1.1.43-r4 \
      postgresql17-client=17.12-r1 \
      shared-mime-info=2.4-r7 \
      tzdata=2026f-r0 && \
    apk add -U --no-cache --virtual build-dependencies \
      build-base=0.5-r4 \
      git=2.56.1-r0 \
      libxslt-dev=1.1.43-r4 \
      postgresql17-dev=17.12-r1 \
      yaml=0.2.7-r0 \
      yaml-dev=0.2.7-r0 && \
    bundle config set --local without "development test" && \
    bundle install --jobs=8 && \
    cp config/database.yml.k8 config/database.yml && \
    RAILS_ENV=production SECRET_KEY_BASE_DUMMY=1 bundle exec rails assets:precompile && \
    rm -rf tmp/* && \
    apk del build-dependencies && \
    rm -rf /var/cache/apk/ && \
    mkdir -p /secure-tmp && chmod 700 /secure-tmp && \
    mkdir -p /secure-tmp/log && chmod 700 /secure-tmp/log && \
    ln -s .env.prod .env

USER 65534

ENTRYPOINT [".docker/app/entrypoint.sh"]
EXPOSE 3000

CMD ["rails", "server", "-b", "0.0.0.0"]
