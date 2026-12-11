SELECT
  product_name,
  shipment_status
FROM
  products
WHERE
  shipment_status IN ('shipped', 'preparing', 'out of stock')

-- equivalent to:

SELECT
  product_name,
  shipment_status
FROM
  products
WHERE
  shipment_status = 'shipped'
  OR shipment_status = 'preparing'
  OR shipment_status = 'out of stock';
