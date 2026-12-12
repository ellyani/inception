FROM debian:bookworm

RUN apt-get update && apt-get install -y \
    php \
    php-fpm \
    php-mysql \
    curl \
    mariadb-client \
 && apt-get clean \
 && rm -rf /var/lib/apt/lists/*

# install wp-cli
RUN curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar \
 && chmod +x wp-cli.phar \
 && mv wp-cli.phar /usr/local/bin/wp

# create wordpress directory
RUN mkdir -p /var/www/html

# php config
RUN mkdir -p /run/php \
 && sed -i 's|listen = .*|listen = 9000|' /etc/php/*/fpm/pool.d/www.conf

# copy script
COPY setup.sh /setup.sh
RUN chmod +x /setup.sh

WORKDIR /var/www/html

ENTRYPOINT ["/setup.sh"]
