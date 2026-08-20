-- Master build script for data warehouse and mart pipeline
-- This file runs all steps in sequence to build the complete warehouse and marts
--
-- Usage (Local):
--   Run this script with: duckdb dw_marts.duckdb -c ".read build_dw_marts.sql"
--
-- Usage (MotherDuck):
--   Run this script with: duckdb md:dw_marts -c ".read build_dw_marts.sql"
--   Note: Ensure MOTHERDUCK_TOKEN is already exported in your environment
--   Uncomment the ATTACH statement below to connect to MotherDuck

-- Step 1: DW - Create star schema table
.read 01_create_tables_dw.sql

-- Step 2: DW - Load data from CSV files into tables 
.read 02_load_schema_dw.sql

-- Step 3: Mart - Create flat mart 
.read 03_create_flat_mart.sql

-- Step 4: Mart - Create skills demand mart
.read 04_create_skills_mart.sql

-- Step 5: Mart - Create priority mart
.read 05_create_priority_mart.sql 

-- Step 6: Mart - Create company mart (dimensional mart)
.read 06_create_company_mart.sql

-- Step 7: Mart - Update priority mart 
.read 07_update_priority_mart.sql