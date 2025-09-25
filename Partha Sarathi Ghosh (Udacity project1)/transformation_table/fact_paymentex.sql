CREATE EXTERNAL TABLE dbo.fact_paymentex
WITH
(
    LOCATION = 'star/fact_paymentex',
    DATA_SOURCE = [containerpg112_storagepg001_dfs_core_windows_net],
    FILE_FORMAT = [SynapseDelimitedTextFormat]
)
AS
SELECT 
    (payment_id), 
    (date),       
    (amount),
    (rider_id) 
FROM dbo.paymentex
