SELECT *
FROM shipments
WHERE weight_kg <= 0 OR volume_cbm <= 0 OR freight_cost_eur <= 0 /* this value should'n t be negativ e */