-- Additional database initialization if needed
-- This file runs after the main shortzz_database.sql

-- Set proper charset and collation
ALTER DATABASE shortzz_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Grant all privileges to the user
GRANT ALL PRIVILEGES ON shortzz_db.* TO 'shortzz_user'@'%';
FLUSH PRIVILEGES;

-- Set SQL mode for compatibility
SET GLOBAL sql_mode=(SELECT REPLACE(@@sql_mode,'ONLY_FULL_GROUP_BY',''));

-- Create default admin if not exists (password: admin123)
INSERT IGNORE INTO tbl_admin (admin_username, admin_password, user_type) 
VALUES ('admin', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 1);

-- Set initial app settings if not exists
INSERT IGNORE INTO tbl_settings (id, app_name, admob_android_status, admob_iOS_status, is_deepAR, live_battle, live_dummy_show, gif_support, watermark_status, is_withdrawal_on, registration_bonus_status) 
VALUES (1, 'Shortzz', 0, 0, 0, 1, 1, 1, 0, 1, 0);