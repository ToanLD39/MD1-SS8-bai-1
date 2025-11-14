CREATE OR REPLACE FUNCTION calculate_order_total(order_id_input INT, OUT total NUMERIC)
RETURNS NUMERIC AS $$
BEGIN
    SELECT SUM(quantity * unit_price) INTO total
    FROM order_detail
    WHERE order_id = order_id_input;
END;
$$ LANGUAGE plpgsql;

SELECT SUM(quantity * unit_price) INTO total
FROM order_detail
WHERE order_id = order_id_input;

SELECT calculate_order_total(1);
