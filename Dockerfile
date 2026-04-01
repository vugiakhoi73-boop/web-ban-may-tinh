# Sử dụng Image PHP có sẵn Apache
FROM php:8.1-apache

# Cài đặt các thư viện cần thiết để kết nối MySQL
RUN docker-php-ext-install mysqli pdo pdo_mysql

# Copy toàn bộ code web vào thư mục chạy của Apache trong Container
COPY . /var/www/html/

# Phân quyền cho thư mục web
RUN chown -R www-data:www-data /var/www/html

# Mở cổng 80 để truy cập web
EXPOSE 80