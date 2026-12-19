FROM node:26-trixie@sha256:92161bd46fb90ae229ff170d73c37f231bb152f52d2264b72b8ac5d00c760f21

WORKDIR /app

# Install dependencies first (cached unless package*.json changes)
COPY package*.json ./
RUN npm ci

# Install Chromium and its OS-level dependencies
# This always installs the exact browser revision the npm package expects
RUN npx playwright install --with-deps chromium

COPY . .

CMD ["npx", "playwright", "test"]
