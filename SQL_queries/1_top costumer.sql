SELECT CASE
			WHEN customer_name LIKE 'Atlantic Furniture Co%' THEN 'Atlantic Furniture Co.' 
			WHEN customer_name LIKE 'Pinnacle Electronics%' THEN 'Pinnacle Electronics'
			ELSE customer_name
		END as clean_customer_name /* deleting customers_name's duplicates */,
		
 		round(sum(s.volume_cbm),2) as total_vol_cbm,
		round(sum(s.weight_kg),2) as total_weight_kg,
		round((sum(s.weight_kg)/sum(s.volume_cbm)),2) as logistic_index, /* showing shipment' s density */
		round(sum(s.freight_cost_eur),2)as total_freight_cost_eur,
		count(shipment_id) as  number_of_shipment
		
		
FROM shipments as s
LEFT JOIN customers as cust
ON s.customer_id = cust.customer_id
GROUP BY clean_customer_name
ORDER BY total_vol_cbm  DESC /* order by chosen variable */