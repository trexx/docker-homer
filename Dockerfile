# Download Homer
FROM bash:5.3@sha256:86e6fc84d9b6aee1501da6eeaf3b5c89b7c3dc2b57de12fa4c642d02f8b66fd1 AS download-homer

RUN apk add --no-cache wget gzip unzip

# renovate: datasource=github-releases depName=bastienwirtz/homer versioning=regex:^v(?<major>\d+)\.(?<minor>\d+)\.(?<patch>\d+)$
ENV HOMER_VERSION="v26.12.3"
RUN wget https://github.com/bastienwirtz/homer/releases/download/${HOMER_VERSION}/homer.zip -O /tmp/homer.zip
RUN unzip /tmp/homer.zip -x "logo.png" -x "*.md" -d /tmp/app

RUN /usr/bin/env bash -O extglob -c 'rm -rf /tmp/app/assets/!(icons|manifest.json)'  
RUN /usr/bin/env bash -O globstar -c 'gzip -9 /tmp/app/**/*.{html,js,css,svg,ico}'
RUN ln -s /etc/homer/config.yml /tmp/app/assets/config.yml

# Compile image
FROM scratch AS compile

COPY --from=download-homer /tmp/app /
