
FROM php:8.3-apache

RUN echo "ServerName localhost" >> /etc/apache2/apache2.conf

# Install system dependencies required by PHP extensions
RUN apt-get update && apt-get install -y \
    libpng-dev \
    libjpeg62-turbo-dev \
    libfreetype6-dev \
    libzip-dev \
    libicu-dev \
    libonig-dev \
    libcurl4-openssl-dev \
    libxml2-dev \
    unzip \
    && rm -rf /var/lib/apt/lists/*

# Configure GD extension
RUN docker-php-ext-configure gd \
    --with-freetype \
    --with-jpeg

# Install PHP extensions
RUN docker-php-ext-install -j$(nproc) \
    mbstring \
    mysqli \
    pdo_mysql \
    gd \
    zip \
    intl

# Enable Apache rewrite module
RUN a2enmod rewrite

# Configure PHP
RUN echo "memory_limit=256M" > /usr/local/etc/php/conf.d/limesurvey.ini \
    && echo "upload_max_filesize=32M" >> /usr/local/etc/php/conf.d/limesurvey.ini \
    && echo "post_max_size=32M" >> /usr/local/etc/php/conf.d/limesurvey.ini \
    && echo "max_input_vars=5000" >> /usr/local/etc/php/conf.d/limesurvey.ini

# Copy LimeSurvey source code
COPY . /var/www/html/

# Install custom MSF admin theme
RUN mkdir -p /var/www/html/upload/admintheme/MSF_Red \
    && cp -a /var/www/html/themes/admin/MSF_Red/. \
       /var/www/html/upload/admintheme/MSF_Red/

# Install custom MSF survey theme
RUN mkdir -p /var/www/html/upload/themes/survey/MSF_Theme \
    && cp -a /var/www/html/themes/survey/MSF_Theme/. \
       /var/www/html/upload/themes/survey/MSF_Theme/

# Set permissions
RUN chown -R www-data:www-data /var/www/html

EXPOSE 80
