SELECT 	carr.carrier_name,
		round(sum(s.volume_cbm),2) as total_vol_cbm,
		round(sum(s.weight_kg),2) as total_weight_kg,
		round((sum(s.weight_kg)/sum(s.volume_cbm)),2) as logistic_index, /* showing shipment' s density */
		round(sum(s.freight_cost_eur),2)as total_freight_cost_eur
		
FROM shipments as s
LEFT JOIN carriers as carr
ON s.carrier_id = carr.carrier_id
GROUP BY carrier_name /* need to have more information about one carrier_name */
ORDER BY total_vol_cbm  DESC /* order by chosen variable */
