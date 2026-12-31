FROM node:22-bookworm-slim
WORKDIR /app
ENV NODE_ENV=production HOST=0.0.0.0 PORT=8080
COPY --chown=node:node package.json package-lock.json ./
RUN npm ci --omit=dev --ignore-scripts && npm cache clean --force
COPY --chown=node:node src/ ./src/
COPY --chown=node:node catalogue/product_images.json ./catalogue/product_images.json
COPY --chown=node:node .local/product-images/ ./.local/product-images/
USER node
EXPOSE 8080
CMD ["node", "src/server.js"]
