FROM nextcloud:stable-apache

LABEL org.opencontainers.image.title="nextcloud-stack-local"
LABEL org.opencontainers.image.description="Custom Nextcloud image for local testing before Ansible deployment"
LABEL org.opencontainers.image.source="https://github.com/sepp67/devops_staging_prod_infra"

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        smbclient \
        imagemagick \
        ffmpeg \
    && rm -rf /var/lib/apt/lists/*

COPY docker/custom.config.php /usr/src/nextcloud/config/custom.config.php
