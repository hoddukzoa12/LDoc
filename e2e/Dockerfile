# The Linux environment e2e/run.sh expects: Node, pnpm, and what driving the
# page in WebKitGTK and filming it need. Mount the project and run
# `pnpm run e2e` (or `pnpm run check`) in it.
FROM node:24-bookworm

RUN apt-get update \
 && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
      curl libwebkit2gtk-4.1-0 webkit2gtk-driver \
      xvfb xauth xdotool fonts-noto-cjk ffmpeg \
 && rm -rf /var/lib/apt/lists/*

RUN npm install --global pnpm@12.26.0
