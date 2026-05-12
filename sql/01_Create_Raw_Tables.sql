USE master;
GO

-- ============================================================
-- Create the Olist_DB database 
-- ============================================================

-- Drop and recreate the database to ensure a clean slate
IF DB_ID('Olist_DB') IS NOT NULL
BEGIN
    ALTER DATABASE Olist_DB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE Olist_DB;
END
GO

CREATE DATABASE Olist_DB;
GO

USE Olist_DB;
GO

-- ==========================================================================
-- Create tables with initial NVARCHAR(MAX) data types for all columns
-- ==========================================================================

-- TABLE 1: orders

IF EXISTS (SELECT * FROM sys.tables WHERE name = 'orders')
    DROP TABLE orders;

CREATE TABLE orders (
    [order_id]                          NVARCHAR(MAX),
    [customer_id]                       NVARCHAR(MAX),
    [order_status]                      NVARCHAR(MAX),
    [order_purchase_timestamp]          NVARCHAR(MAX),
    [order_approved_at]                 NVARCHAR(MAX),
    [order_delivered_carrier_date]      NVARCHAR(MAX),
    [order_delivered_customer_date]     NVARCHAR(MAX),
    [order_estimated_delivery_date]     NVARCHAR(MAX)
);
GO


-- TABLE 2: order_items

IF EXISTS (SELECT * FROM sys.tables WHERE name = 'order_items')
    DROP TABLE order_items;

CREATE TABLE order_items (
    [order_id]              NVARCHAR(MAX),
    [order_item_id]         NVARCHAR(MAX),    
    [product_id]            NVARCHAR(MAX),
    [seller_id]             NVARCHAR(MAX),
    [shipping_limit_date]   NVARCHAR(MAX),
    [price]                 NVARCHAR(MAX),
    [freight_value]         NVARCHAR(MAX)
);
GO


-- TABLE 3: order_payments

IF EXISTS (SELECT * FROM sys.tables WHERE name = 'order_payments')
    DROP TABLE order_payments;

CREATE TABLE order_payments (
    [order_id]             NVARCHAR(MAX),
    [payment_sequential]   NVARCHAR(MAX),    
    [payment_type]         NVARCHAR(MAX),   
    [payment_installments] NVARCHAR(MAX),
    [payment_value]        NVARCHAR(MAX)
);
GO


-- TABLE 4: order_reviews

IF EXISTS (SELECT * FROM sys.tables WHERE name = 'order_reviews')
    DROP TABLE order_reviews;

CREATE TABLE order_reviews (
    [review_id]                 NVARCHAR(MAX),
    [order_id]                  NVARCHAR(MAX),
    [review_score]              NVARCHAR(MAX),    
    [review_comment_title]      NVARCHAR(MAX),
    [review_comment_message]    NVARCHAR(MAX),
    [review_creation_date]      NVARCHAR(MAX),
    [review_answer_timestamp]   NVARCHAR(MAX)
);
GO


-- TABLE 5: customers

IF EXISTS (SELECT * FROM sys.tables WHERE name = 'customers')
    DROP TABLE customers;

CREATE TABLE customers (
    [customer_id]              NVARCHAR(MAX),    
    [customer_unique_id]       NVARCHAR(MAX),    
    [customer_zip_code_prefix] NVARCHAR(MAX),
    [customer_city]            NVARCHAR(MAX),
    [customer_state]           NVARCHAR(MAX)
);
GO


-- TABLE 6: sellers

IF EXISTS (SELECT * FROM sys.tables WHERE name = 'sellers')
    DROP TABLE sellers;

CREATE TABLE sellers (
    [seller_id]              NVARCHAR(MAX),
    [seller_zip_code_prefix] NVARCHAR(MAX),
    [seller_city]            NVARCHAR(MAX),
    [seller_state]           NVARCHAR(MAX)
);
GO


-- TABLE 7: products

IF EXISTS (SELECT * FROM sys.tables WHERE name = 'products')
    DROP TABLE products;

CREATE TABLE products (
    [product_id]                   NVARCHAR(MAX),
    [product_category]        NVARCHAR(MAX),   
    [product_name_lenght]          NVARCHAR(MAX),
    [product_description_lenght]   NVARCHAR(MAX),
    [product_photos_qty]           NVARCHAR(MAX),
    [product_length_cm]             NVARCHAR(MAX),
    [product_height_cm]            NVARCHAR(MAX),
    [product_width_cm]            NVARCHAR(MAX)
);
GO


-- TABLE 8: category_translation

IF EXISTS (SELECT * FROM sys.tables WHERE name = 'category_translation')
    DROP TABLE category_translation;

CREATE TABLE category_translation (
    [product_category_name]         NVARCHAR(MAX),    
    [product_category_name_english] NVARCHAR(MAX)     
);
GO


-- TABLE 9: geolocation

IF EXISTS (SELECT * FROM sys.tables WHERE name = 'geolocation')
    DROP TABLE geolocation;

CREATE TABLE geolocation (
    [geolocation_zip_code_prefix] NVARCHAR(MAX),
    [geolocation_lat]             NVARCHAR(MAX),
    [geolocation_lng]             NVARCHAR(MAX),
    [geolocation_city]            NVARCHAR(MAX),
    [geolocation_state]           NVARCHAR(MAX)
);
GO