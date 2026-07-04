SELECT 
	carr.mode, 
	s.status, 
	count(shipment_id) as n_shipment,
	SUM(COUNT(s.shipment_id)) OVER(PARTITION BY carr.mode) AS tot_shipment_mode, /* visualize total number of shipment from different modes  */
	ROUND(COUNT(s.shipment_id) * 100.0 / SUM(COUNT(s.shipment_id)) OVER(PARTITION BY carr.mode),2) AS relative_percent_mode /* visualize te relative percentage between number of shipment and number of shipment per mode */
FROM shipments as s
LEFT JOIN carriers as carr
ON s.carrier_id = carr.carrier_id
GROUP BY carr.mode, s.status
ORDER BY s.status, relative_percent_mode DESC
