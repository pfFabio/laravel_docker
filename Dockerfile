# 1. Imagem base
FROM php:8.1-fpm

# 2. Instalação do Composer (melhor feito como uma cópia de uma imagem separada)
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# 3. Atualiza, instala as dependências e LIMPA O CACHE
RUN apt-get update && apt-get install -y \
    git \
    curl \
    libpq-dev \
    libzip-dev \
    libjpeg-dev \
    libpng-dev \
    zip \
    unzip \
    && rm -rf /var/lib/apt/lists/*

# 4. Habilita as extensões do PHP (pdo_mysql e as essenciais zip, gd)
RUN docker-php-ext-install pdo_mysql gd zip

# 5. Define o diretório de trabalho
WORKDIR /var/www

# 6. Copia o código do aplicativo
COPY . /var/www

# 7. Define as permissões para o usuário www-data (o padrão do php-fpm)
RUN chown -R www-data:www-data /var/www

# 8. Define o usuário para o restante dos comandos
USER www-data

# O comando de inicialização padrão da imagem php:8.1-fpm já é o fpm
# CMD ["php-fpm"]