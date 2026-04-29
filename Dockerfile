FROM node:20-alpine

# create non-root user
RUN addgroup app && adduser -S -G app app

WORKDIR /app

# install deps first (cache optimization)
COPY package*.json ./

RUN chown -R app:app /app
USER app

RUN npm install

# copy project files
COPY . .

EXPOSE 5173

# IMPORTANT: run vite directly with host binding
CMD ["npx", "vite", "--host", "0.0.0.0"]