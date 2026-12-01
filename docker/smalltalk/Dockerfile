FROM debian:bullseye-slim@sha256:e5b6442dd2e9684cf5e87d8338b5968f3b348636fc0be6d7850a381e3731a2bd
RUN echo "deb http://deb.debian.org/debian bullseye main" > /etc/apt/sources.list && apt-get update && apt-get install -y --no-install-recommends gnu-smalltalk=3.2.5-1.3+b2 && rm -rf /var/lib/apt/lists/*
RUN echo "'Smalltalk OK' displayNl." > /tmp/check.st && gst -q /tmp/check.st | grep -x 'Smalltalk OK'
