FROM node:26-trixie@sha256:f7efbd697621b9f37c18767f5e02f116b2301818fb967b56ee7c049fa5d64be4

WORKDIR /app

# Install dependencies first (cached unless package*.json changes)
COPY package*.json ./
RUN npm ci

# Install Chromium and its OS-level dependencies
# This always installs the exact browser revision the npm package expects
RUN npx playwright install --with-deps chromium

COPY . .

CMD ["npx", "playwright", "test"]
