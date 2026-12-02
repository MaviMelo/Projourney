FROM php:8.4-fpm-alpine
WORKDIR /var/www/html

# Instala extensões PHP e utilitários essenciais para o Laravel
RUN apk add --no-cache \
    libpng-dev \
    libzip-dev \
    zip \
    unzip \
    git \
    curl \
    iputils-ping \
    icu-dev \
    nodejs \
    npm \
 && docker-php-ext-install pdo_mysql bcmath gd zip intl

# Copia o binário do Composer para a imagem final (mantendo-o disponível no contêiner)
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# Copia o código-fonte do projeto
COPY . .

# Instala as dependências PHP e gera o autoload otimizado
RUN composer install --no-interaction --prefer-dist --optimize-autoloader

# Instala dependências do frontend e faz build do Vite (se aplicável)
RUN if [ -f package-lock.json ]; then npm ci && npm run build; fi \
 && cp public/build/.vite/manifest.json public/build/manifest.json 2>/dev/null || true

# Ajusta permissões para o usuário do PHP-FPM
RUN chown -R www-data:www-data /var/www/html/storage /var/www/html/bootstrap/cache

EXPOSE 9000

CMD ["php-fpm"]
