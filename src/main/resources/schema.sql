-- 1. Таблиця для бекенду OrderController.java
CREATE TABLE IF NOT EXISTS "order" (
                                       id SERIAL PRIMARY KEY,
                                       customer_id INTEGER NOT NULL,
                                       order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
                                       status VARCHAR(50) NOT NULL
);

-- 2. Внутрішня конфігурація для Exporter (рекомендується)
-- Створіть користувача з мінімальними правами для моніторингу
CREATE USER prometheus_exporter WITH PASSWORD 'some_secure_password';
GRANT pg_read_all_stats TO prometheus_exporter;