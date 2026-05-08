#!/bin/bash

# Thiết lập quyền
chown -R www-data:www-data /var/www/storage /var/www/bootstrap/cache /var/www/public
chmod -R 775 /var/www/storage /var/www/bootstrap/cache /var/www/public

# Clear cache
php artisan config:clear
php artisan cache:clear

# Cài đặt key Laravel
php artisan key:generate --force

# Tạo symbolic link từ storage sang public
php artisan storage:link --force

# Cache config
php artisan config:cache

# Chạy PHP development server
php artisan serve --host=0.0.0.0 --port=80
