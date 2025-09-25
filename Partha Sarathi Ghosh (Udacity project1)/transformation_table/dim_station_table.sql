CREATE EXTERNAL TABLE dbo.dim_station_table
WITH
(
	LOCATION = 'star/dim_station_table',
	DATA_SOURCE = [containerpg112_storagepg001_dfs_core_windows_net],
	FILE_FORMAT = [SynapseDelimitedTextFormat]
) AS 
Select [station_id] ,
	[name] ,
	[latitude] ,
	[longitude] from dbo.stationex