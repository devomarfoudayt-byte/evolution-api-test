# 1. استخدام صورة Node.js رسمية ومفتوحة للجميع
FROM node:20-alpine AS builder

WORKDIR /app

# 2. استคลون السورس كود الرسمي لـ Evolution API
RUN apk add --no-co-cache git \
    && git clone https://github.com/EvolutionAPI/evolution-api.git . \
    && npm install -g pnpm \
    && pnpm install \
    && pnpm build

# 3. مرحلة التشغيل
FROM node:20-alpine

WORKDIR /app

COPY --from=builder /app ./

EXPOSE 8080

CMD ["node", "dist/main.js"]
