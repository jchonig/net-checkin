FROM node:26-trixie@sha256:649bf8f021a612ea9e7f65ca019962367d0da8a51eda87f42ea53ccd2f280a5f

WORKDIR /app

# Install dependencies first (cached unless package*.json changes)
COPY package*.json ./
RUN npm ci

# Install Chromium and its OS-level dependencies
# This always installs the exact browser revision the npm package expects
RUN npx playwright install --with-deps chromium

COPY . .

CMD ["npx", "playwright", "test"]
