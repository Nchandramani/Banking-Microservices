-- This file runs automatically when MySQL container starts
-- It creates all the databases needed by each service

CREATE DATABASE IF NOT EXISTS user_service;
CREATE DATABASE IF NOT EXISTS account_service;
CREATE DATABASE IF NOT EXISTS fund_transfer_service;
CREATE DATABASE IF NOT EXISTS transaction_service;
CREATE DATABASE IF NOT EXISTS sequence_db;

-- Grant all permissions to root
GRANT ALL PRIVILEGES ON user_service.* TO 'root'@'%';
GRANT ALL PRIVILEGES ON account_service.* TO 'root'@'%';
GRANT ALL PRIVILEGES ON fund_transfer_service.* TO 'root'@'%';
GRANT ALL PRIVILEGES ON transaction_service.* TO 'root'@'%';
GRANT ALL PRIVILEGES ON sequence_db.* TO 'root'@'%';

FLUSH PRIVILEGES;