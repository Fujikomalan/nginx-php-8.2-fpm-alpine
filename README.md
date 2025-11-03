# nginx-php:8.2-fpm-alpine

A lightweight Docker image based on **Alpine Linux** that bundles **Nginx**, **PHP-FPM 8.2**, and **MySQL support** — optimized for serving PHP web applications efficiently.

---

## 🧱 Image Overview

**Base Image:** `php:8.2-fpm-alpine`  
**Included Components:**
- **Nginx** – High-performance web server  
- **PHP 8.2 (FPM)** – FastCGI Process Manager for handling PHP scripts  
- **MySQL Support** – via compiled PHP extensions: `mysqli`, `pdo`, `pdo_mysql`

---

## 📁 Directory Structure

| Path | Description |
|------|--------------|
| `/var/www/html/` | Default document root (place your website files here) |
| `/etc/nginx/conf.d/` | Nginx configuration directory |
| `/usr/local/etc/php-fpm.d/` | PHP-FPM configuration directory |

---

## 🧩 PHP Extension Locations

| Purpose | Path |
|----------|------|
| **Compiled extensions (.so)** | `/usr/local/lib/php/extensions/no-debug-non-zts-*` |
| **Extension config (.ini)** | `/usr/local/etc/php/conf.d/` |
| **Core PHP config** | `/usr/local/etc/php/php.ini` |

These directories contain all compiled PHP extensions, their configuration files, and the main PHP configuration file used by the image.

---

## 🚀 Exposed Port

| Port | Purpose |
|------|----------|
| **80** | HTTP web traffic |

---

## 🧩 Usage

### Run the container

```bash
docker run -d \
  -p 8080:80 \
  -v $(pwd)/website:/var/www/html \
  nginx-php:8.2-fpm-alpine
```
### 🧾 Test Page Paths

| URLs |
|------|
| `http://localhost/index.php` |
| `http://localhost/hostname.php` |




