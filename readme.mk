# Logistic Data analysis - take home exercise
** candidate ** : Biscardi Lorenzo
** role ** : Junior Data Analyst

## doing an analysis on a sample shiplog database

**SQL(SQLite)**: used to create queries to lookup needed infomrations
the first two used to find top customers and carriers in terms of total volume in cubic meters
the third one used to find how shipment were distibuted by shipemts' mode and status
the last two used to lookup to various anomalies like negative values or miswritten dates 

**PowerBI**: used to create a report and visualize the various database's insights

**executive summary**:
Q1: Who are the most relevant customers and carriers in terms of shipment volume and/or freight cost? Is there anything suspicious or unusual when observing the master data (anagrafiche)?
In terms of volume Atlantic Furniture Co. is the first one even if it is a pmi. This probably because did a lot of shipments instead, for exapmle, key account Nordic Textiles AB, which it is did less shipments.
There are unusual values for example there isn't one carrier name in carrier table orthere isn't costal imports's origin country 

Q2:How are shipments distributed by transport mode and delivery status?
Sea shipment mode is the more commor but road mode has the most shipemnts' cancellation's index.

Q3:Are there any shipments or values that seem anomalous or suspicious? How did you identify them, and what would you do to verify or correct them?
Dates hasn't anomalies, but weight value have some negative values, in this case I could eliminate them, but I would lose some informations, or asked to the data engineer to double check written datas otherwise I could turn them in positive values.
To identify them I used a where clause in sql 

Q4:If you had to choose a single metric to monitor every single week for this business, which one would you choose and why?
I think the status shipment's relative percent could be a good metric because in this way We could act in time and try to find a solution to reduce percentages of cancelled or daleyed shipments