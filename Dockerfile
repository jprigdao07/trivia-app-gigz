
FROM node:24-bookworm-slim

WORKDIR /app

# Install FFmpeg for video cropping
RUN apt-get update \
    && apt-get install -y --no-install-recommends ffmpeg \
    && rm -rf /var/lib/apt/lists/*

COPY package*.json ./

RUN npm ci --omit=dev

# Verify bcrypt native module works inside the Linux image
RUN node -e "const bcrypt=require('bcrypt'); bcrypt.hash('build-check',4).then(hash=>bcrypt.compare('build-check',hash)).then(ok=>{if(!ok)process.exit(1);console.log('bcrypt native module test passed');}).catch(err=>{console.error(err);process.exit(1);})"

COPY . .

ENV NODE_ENV=production

EXPOSE 8080

CMD ["npm", "start"]

