/*
===============================================================================
Stored Procedure: Load Base Layer (Source -> Base)
===============================================================================
Script Purpose:
    This stored procedure loads data into the 'base' schema from external CSV files. 
    It performs the following actions:
    - Truncates the base tables before loading data.
    - Uses the `BULK INSERT` command to load data from csv Files to base tables.

Parameters:
    None. 
	  This stored procedure does not accept any parameters or return any values.


===============================================================================
*/
CREATE OR ALTER PROCEDURE base.load_bronze AS
BEGIN
	DECLARE @start_time DATETIME, @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME; 
	BEGIN TRY
		SET @batch_start_time = GETDATE();
		PRINT '================================================';
		PRINT 'Loading Base Layer';
		PRINT '================================================';

		PRINT '------------------------------------------------';
		PRINT 'Loading CRM Tables';
		PRINT '------------------------------------------------';

		SET @start_time = GETDATE();
		PRINT '>> Truncating Table: base.crm_cust_info';
		TRUNCATE TABLE base.crm_cust_info;
		PRINT '>> Inserting Data Into: base.crm_cust_info';
		BULK INSERT base.crm_cust_info
		FROM "D:\projects\DWH\datasets\source_crm\cust_info.csv"
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '>> -------------';

        SET @start_time = GETDATE();
		PRINT '>> Truncating Table: base.crm_prd_info';
		TRUNCATE TABLE base.crm_prd_info;

		PRINT '>> Inserting Data Into: base.crm_prd_info';
		BULK INSERT base.crm_prd_info
		FROM "D:\projects\DWH\datasets\source_crm\prd_info.csv"
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '>> -------------';

        SET @start_time = GETDATE();
		PRINT '>> Truncating Table: base.crm_sales_details';
		TRUNCATE TABLE base.crm_sales_details;
		PRINT '>> Inserting Data Into: base.crm_sales_details';
		BULK INSERT base.crm_sales_details
		FROM "D:\projects\DWH\datasets\source_crm\sales_details.csv"
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '>> -------------';

		PRINT '------------------------------------------------';
		PRINT 'Loading ERP Tables';
		PRINT '------------------------------------------------';
		
		SET @start_time = GETDATE();
		PRINT '>> Truncating Table: base.erp_loc_a101';
		TRUNCATE TABLE base.erp_loc_a101;
		PRINT '>> Inserting Data Into: base.erp_loc_a101';
		BULK INSERT base.erp_loc_a101
		FROM "D:\projects\DWH\datasets\source_erp\LOC_A101.csv"
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '>> -------------';

		SET @start_time = GETDATE();
		PRINT '>> Truncating Table: base.erp_cust_az12';
		TRUNCATE TABLE base.erp_cust_az12;
		PRINT '>> Inserting Data Into: base.erp_cust_az12';
		BULK INSERT base.erp_cust_az12
		FROM "D:\projects\DWH\datasets\source_erp\CUST_AZ12.csv"
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '>> -------------';

		SET @start_time = GETDATE();
		PRINT '>> Truncating Table: base.erp_px_cat_g1v2';
		TRUNCATE TABLE base.erp_px_cat_g1v2;
		PRINT '>> Inserting Data Into: base.erp_px_cat_g1v2';
		BULK INSERT base.erp_px_cat_g1v2
		FROM "D:\projects\DWH\datasets\source_erp\PX_CAT_G1V2.csv"
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '>> -------------';

		SET @batch_end_time = GETDATE();
		PRINT '=========================================='
		PRINT 'Loading Base Layer is Completed';
        PRINT '   - Total Load Duration: ' + CAST(DATEDIFF(SECOND, @batch_start_time, @batch_end_time) AS NVARCHAR) + ' seconds';
		PRINT '=========================================='
	END TRY
	BEGIN CATCH
		PRINT '=========================================='
		PRINT 'ERROR OCCURED DURING LOADING BASE LAYER'
		PRINT 'Error Message' + ERROR_MESSAGE();
		PRINT 'Error Message' + CAST (ERROR_NUMBER() AS NVARCHAR);
		PRINT 'Error Message' + CAST (ERROR_STATE() AS NVARCHAR);
		PRINT '=========================================='
	END CATCH
END
