FROM node:26-trixie@sha256:dbb2466ce9312874d6fb2e7424c0b85a11ba3da17d1c322d0760c78c47d031ff

WORKDIR /app

# Install dependencies first (cached unless package*.json changes)
COPY package*.json ./
RUN npm ci

# Install Chromium and its OS-level dependencies
# This always installs the exact browser revision the npm package expects
RUN npx playwright install --with-deps chromium

COPY . .

CMD ["npx", "playwright", "test"]
