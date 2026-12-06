BEGIN;

-- Создание индексов по внешним ключам на фактических таблицах
-- Фактическая таблица товаров в заказе
CREATE INDEX IF NOT EXISTS idx_fact_order_items_product_id ON gold.fact_order_items (product_id);
CREATE INDEX IF NOT EXISTS idx_fact_order_items_customer_id ON gold.fact_order_items (customer_id);
CREATE INDEX IF NOT EXISTS idx_fact_order_items_seller_id ON gold.fact_order_items (seller_id);

-- Фактическая таблица отзывов о заказах
CREATE INDEX IF NOT EXISTS idx_fact_order_reviews_order_id ON gold.fact_order_reviews (order_id);
CREATE INDEX IF NOT EXISTS idx_fact_order_reviews_customer_id ON gold.fact_order_reviews (customer_id);

-- Фактическая таблица о методах оплаты заказов
CREATE INDEX IF NOT EXISTS idx_fact_order_payments_customer_id ON gold.fact_order_payments (customer_id);

COMMIT;
