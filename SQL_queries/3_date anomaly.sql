SELECT 
		booking_date,
		departure_date,
		arrival_date
FROM shipments
WHERE julianday(arrival_date) <= julianday(departure_date) OR julianday(arrival_date) <= julianday(booking_date) OR julianday(departure_date) <= julianday(booking_date)
/* a shipment couldn't arrive before his booking or depatrture,same fro departure before booking */