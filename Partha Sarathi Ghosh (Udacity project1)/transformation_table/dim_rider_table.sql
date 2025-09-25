CREATE EXTERNAL TABLE dbo.dim_rider_table

WITH
(
	LOCATION = 'star/dim_rider_table',
	DATA_SOURCE = [containerpg112_storagepg001_dfs_core_windows_net],
	FILE_FORMAT = [SynapseDelimitedTextFormat]
) AS
 

 SELECT [rider_id] ,
	[first] ,
	[last] ,
	[address] ,
	[birthday] ,
	[account_start_date],
	[account_end_date],
	[is_member]
	from dbo.riderex