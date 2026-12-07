-- Cuirelite / Hostinger MySQL schema
-- Select the NEW empty database in phpMyAdmin, then import this file.
-- Structure only: no demo products, orders, customers or administrator accounts.
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

CREATE TABLE IF NOT EXISTS admin_users (
 id INT NOT NULL AUTO_INCREMENT, email VARCHAR(255) NOT NULL, password VARCHAR(255) NOT NULL,
 name VARCHAR(255) NOT NULL, role VARCHAR(50) DEFAULT 'admin', is_active TINYINT(1) DEFAULT 1,
 created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP, PRIMARY KEY(id), UNIQUE KEY uq_admin_users_email(email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS categories (
 id INT NOT NULL AUTO_INCREMENT, name VARCHAR(255) NOT NULL, name_ar VARCHAR(255) NULL,
 slug VARCHAR(255) NOT NULL, description TEXT NULL, image TEXT NULL, parent_id INT NULL,
 is_active TINYINT(1) DEFAULT 1, sort_order INT DEFAULT 0, created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
 PRIMARY KEY(id), UNIQUE KEY uq_categories_slug(slug), KEY idx_categories_parent_id(parent_id),
 CONSTRAINT fk_categories_parent FOREIGN KEY(parent_id) REFERENCES categories(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS products (
 id INT NOT NULL AUTO_INCREMENT, name VARCHAR(255) NOT NULL, name_ar VARCHAR(255) NULL,
 slug VARCHAR(255) NOT NULL, description TEXT NULL, description_ar TEXT NULL,
 price DECIMAL(10,2) NOT NULL, compare_price DECIMAL(10,2) NULL, category_id INT NULL,
 images JSON NULL, video_url TEXT NULL, sizes JSON NULL, colors JSON NULL, stock INT DEFAULT 0,
 quantity_discount INT DEFAULT 0, sku VARCHAR(100) NULL, is_active TINYINT(1) DEFAULT 1,
 is_featured TINYINT(1) DEFAULT 0, is_new_arrival TINYINT(1) DEFAULT 0,
 material VARCHAR(255) NULL, material_ar VARCHAR(255) NULL, related_product_ids JSON NULL,
 created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
 updated_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 PRIMARY KEY(id), UNIQUE KEY uq_products_slug(slug), KEY idx_products_category_id(category_id),
 CONSTRAINT fk_products_category FOREIGN KEY(category_id) REFERENCES categories(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS customers (
 id INT NOT NULL AUTO_INCREMENT, name VARCHAR(255) NOT NULL, phone VARCHAR(50) NOT NULL,
 email VARCHAR(255) NULL, city VARCHAR(255) NULL, address TEXT NULL, total_orders INT DEFAULT 0,
 total_spent DECIMAL(10,2) DEFAULT 0.00, last_order_at TIMESTAMP NULL,
 created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP, PRIMARY KEY(id), KEY idx_customers_phone(phone), KEY idx_customers_email(email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS orders (
 id INT NOT NULL AUTO_INCREMENT, order_number VARCHAR(50) NOT NULL, customer_id INT NULL,
 customer_name VARCHAR(255) NOT NULL, customer_email VARCHAR(255) NULL, customer_phone VARCHAR(50) NULL,
 shipping_address TEXT NOT NULL, city VARCHAR(255) NULL, status VARCHAR(50) DEFAULT 'new',
 total_amount DECIMAL(10,2) NOT NULL, shipping_cost DECIMAL(10,2) DEFAULT 0.00,
 discount DECIMAL(10,2) DEFAULT 0.00, payment_method VARCHAR(50) NULL, coupon_code VARCHAR(50) NULL,
 items JSON NULL, notes TEXT NULL, internal_notes TEXT NULL,
 created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
 updated_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 PRIMARY KEY(id), UNIQUE KEY uq_orders_order_number(order_number), KEY idx_orders_customer_id(customer_id), KEY idx_orders_status(status),
 CONSTRAINT fk_orders_customer FOREIGN KEY(customer_id) REFERENCES customers(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS coupons (
 id INT NOT NULL AUTO_INCREMENT, code VARCHAR(50) NOT NULL, type VARCHAR(20) NOT NULL,
 value DECIMAL(10,2) NOT NULL, min_order_amount DECIMAL(10,2) NULL, max_uses INT NULL,
 used_count INT DEFAULT 0, start_date TIMESTAMP NULL, end_date TIMESTAMP NULL,
 is_active TINYINT(1) DEFAULT 1, created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
 PRIMARY KEY(id), UNIQUE KEY uq_coupons_code(code)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS hero_slides (
 id INT NOT NULL AUTO_INCREMENT, title VARCHAR(255) NULL, title_ar VARCHAR(255) NULL,
 subtitle VARCHAR(500) NULL, subtitle_ar VARCHAR(500) NULL, image TEXT NULL,
 button_text VARCHAR(100) NULL, button_text_ar VARCHAR(100) NULL, link TEXT NULL,
 is_active TINYINT(1) DEFAULT 1, `order` INT DEFAULT 0, created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
 PRIMARY KEY(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS banners (
 id INT NOT NULL AUTO_INCREMENT, title VARCHAR(255) NULL, title_ar VARCHAR(255) NULL,
 subtitle VARCHAR(500) NULL, subtitle_ar VARCHAR(500) NULL, image TEXT NULL,
 button_text VARCHAR(100) NULL, button_text_ar VARCHAR(100) NULL, link TEXT NULL,
 position VARCHAR(50) DEFAULT 'homepage', is_active TINYINT(1) DEFAULT 1, `order` INT DEFAULT 0,
 created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP, PRIMARY KEY(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS pages (
 id INT NOT NULL AUTO_INCREMENT, title VARCHAR(255) NOT NULL, title_ar VARCHAR(255) NULL,
 slug VARCHAR(255) NOT NULL, content TEXT NULL, content_ar TEXT NULL, meta_description TEXT NULL,
 is_active TINYINT(1) DEFAULT 1, created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
 updated_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 PRIMARY KEY(id), UNIQUE KEY uq_pages_slug(slug)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS testimonials (
 id INT NOT NULL AUTO_INCREMENT, customer_name VARCHAR(255) NOT NULL, customer_city VARCHAR(255) NULL,
 rating INT DEFAULT 5, `text` TEXT NOT NULL, is_active TINYINT(1) DEFAULT 1, sort_order INT DEFAULT 0,
 created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP, PRIMARY KEY(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS uploaded_files (
 id INT NOT NULL AUTO_INCREMENT, filename VARCHAR(255) NOT NULL, original_name VARCHAR(255) NULL,
 mime_type VARCHAR(100) NULL, data LONGTEXT NOT NULL, url VARCHAR(500) NOT NULL, size INT NULL,
 created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP, PRIMARY KEY(id), KEY idx_uploaded_files_filename(filename)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS product_offers (
 id INT NOT NULL AUTO_INCREMENT, product_id INT NULL, name VARCHAR(255) NOT NULL, name_ar VARCHAR(255) NULL,
 quantity INT NOT NULL, price DECIMAL(10,2) NOT NULL, original_price DECIMAL(10,2) NULL,
 promo_text VARCHAR(255) NULL, promo_text_ar VARCHAR(255) NULL, is_active TINYINT(1) DEFAULT 1,
 is_default TINYINT(1) DEFAULT 0, sort_order INT DEFAULT 0, created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
 PRIMARY KEY(id), KEY idx_product_offers_product_id(product_id),
 CONSTRAINT fk_product_offers_product FOREIGN KEY(product_id) REFERENCES products(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS store_settings (
 id INT NOT NULL AUTO_INCREMENT, `key` VARCHAR(255) NOT NULL, `value` TEXT NULL,
 updated_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 PRIMARY KEY(id), UNIQUE KEY uq_store_settings_key(`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS offers (
 id INT NOT NULL AUTO_INCREMENT, name VARCHAR(255) NOT NULL, name_ar VARCHAR(255) NULL,
 quantity INT NOT NULL DEFAULT 1, price DECIMAL(10,2) NOT NULL, original_price DECIMAL(10,2) NULL,
 badge VARCHAR(100) NULL, badge_ar VARCHAR(100) NULL, is_active TINYINT(1) DEFAULT 1,
 is_default TINYINT(1) DEFAULT 0, sort_order INT DEFAULT 0, created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
 updated_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP, PRIMARY KEY(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

SET FOREIGN_KEY_CHECKS = 1;
