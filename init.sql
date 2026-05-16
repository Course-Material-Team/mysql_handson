CREATE DATABASE IF NOT EXISTS handson_db
  CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

    GRANT ALL PRIVILEGES ON handson_db.* TO 'handson_user'@'%';
    FLUSH PRIVILEGES;
