CREATE EXTERNAL TABLE dbo.fact_tripex
WITH
(
    LOCATION = 'star/fact_tripex',
    DATA_SOURCE = [containerpg112_storagepg001_dfs_core_windows_net],
    FILE_FORMAT = [SynapseDelimitedTextFormat]
)
AS
SELECT 
    t.trip_id,
    t.rider_id,            
    t.start_station_id,
    t.end_station_id,
    t.start_at,
    t.ended_at,
    t.rideable_type,

     DATEDIFF(
        MINUTE, 
        TRY_CONVERT(DATETIME2, t.start_at), 
        TRY_CONVERT(DATETIME2, t.ended_at)
    ) AS Duration,

    DATEDIFF(
        YEAR, 
        TRY_CONVERT(DATE, r.birthday), 
        TRY_CONVERT(DATE, t.start_at)
    ) AS age_at_ridetime

FROM dbo.tripex AS t
LEFT JOIN dbo.riderex AS r
    ON t.rider_id = r.rider_id;