-- Пользователь приложения. Он не входит в резервную копию базы,
-- поэтому на новом сервере его нужно создать отдельно (под root).
DROP USER IF EXISTS 'shop_app'@'localhost';
CREATE USER 'shop_app'@'localhost' IDENTIFIED BY 'ShopApp#2026';
GRANT SELECT, INSERT, UPDATE, DELETE ON shop_db.* TO 'shop_app'@'localhost';
