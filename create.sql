-- Creation of Travel Consultant Database
-- MySQL Compatible Script

CREATE DATABASE travel_consultant_db;
USE travel_consultant_db;

-- Creating Tables

CREATE TABLE CONSULTANT (
    CONS_ID       INT             NOT NULL AUTO_INCREMENT,
    CONS_FNAME    VARCHAR(50)     NOT NULL,
    CONS_LNAME    VARCHAR(50)     NOT NULL,
    CONS_COMMRATE DECIMAL(10, 2)  NOT NULL,
    PRIMARY KEY (CONS_ID)
);

CREATE TABLE CUSTOMER (
    CUS_ID          INT             NOT NULL AUTO_INCREMENT,
    CUS_FNAME       VARCHAR(50)     NOT NULL,
    CUS_LNAME       VARCHAR(50)     NOT NULL,
    CUS_DIETARY_REQ VARCHAR(100),
    CONS_ID         INT             NOT NULL,
    PRIMARY KEY (CUS_ID),
    CONSTRAINT fk_customer_consultant
        FOREIGN KEY (CONS_ID) REFERENCES CONSULTANT(CONS_ID)
);

CREATE TABLE INQUIRY (
    INQ_ID         INT             NOT NULL AUTO_INCREMENT,
    INQ_DATE       DATE            NOT NULL,
    INQ_BUDGET_MAX DECIMAL(10, 2)  NOT NULL,
    CUS_ID         INT             NOT NULL,
    PRIMARY KEY (INQ_ID),
    CONSTRAINT fk_inquiry_customer
        FOREIGN KEY (CUS_ID) REFERENCES CUSTOMER(CUS_ID)
);

CREATE TABLE GUEST (
    GUEST_ID       INT      NOT NULL AUTO_INCREMENT,
    GUEST_AGE      INT      NOT NULL,
    GUEST_IS_CHILD BOOLEAN  NOT NULL DEFAULT FALSE,
    INQ_ID         INT      NOT NULL,
    PRIMARY KEY (GUEST_ID),
    CONSTRAINT fk_guest_inquiry
        FOREIGN KEY (INQ_ID) REFERENCES INQUIRY(INQ_ID)
);

CREATE TABLE ITINERARY (
    ITIN_ID         INT          NOT NULL AUTO_INCREMENT,
    ITIN_START_DATE DATE         NOT NULL,
    ITIN_STATUS     VARCHAR(10)  NOT NULL,
    CUS_ID          INT          NOT NULL,
    PRIMARY KEY (ITIN_ID),
    CONSTRAINT fk_itinerary_customer
        FOREIGN KEY (CUS_ID) REFERENCES CUSTOMER(CUS_ID)
);

CREATE TABLE INVOICE (
    INV_ID      INT             NOT NULL AUTO_INCREMENT,
    INV_AMOUNT  DECIMAL(10, 2)  NOT NULL,
    INV_DUE_DATE DATE           NOT NULL,
    ITIN_ID     INT             NOT NULL,
    PRIMARY KEY (INV_ID),
    CONSTRAINT fk_invoice_itinerary
        FOREIGN KEY (ITIN_ID) REFERENCES ITINERARY(ITIN_ID)
);

CREATE TABLE DESTINATION (
    DES_ID      INT           NOT NULL AUTO_INCREMENT,
    DES_NAME    VARCHAR(100)  NOT NULL,
    DES_COUNTRY VARCHAR(50)   NOT NULL,
    PRIMARY KEY (DES_ID)
);

CREATE TABLE SUPPLIER (
    SUP_ID          INT             NOT NULL AUTO_INCREMENT,
    SUP_NAME        VARCHAR(100)    NOT NULL,
    SUP_TYPE        VARCHAR(50)     NOT NULL,
    SUP_HAS_AIRSTRIP BOOLEAN        NOT NULL DEFAULT FALSE,
    SUP_STAR_RATING INT,
    SUP_BASE_COST   DECIMAL(10, 2)  NOT NULL,
    DES_ID          INT             NOT NULL,
    PRIMARY KEY (SUP_ID),
    CONSTRAINT fk_supplier_destination
        FOREIGN KEY (DES_ID) REFERENCES DESTINATION(DES_ID)
);

CREATE TABLE ITINERARY_SUPPLIER (
    ITIN_ID        INT   NOT NULL,
    SUP_ID         INT   NOT NULL,
    BOOKING_DATE   DATE  NOT NULL,
    PRIMARY KEY (ITIN_ID, SUP_ID),
    CONSTRAINT fk_itinerarysup_itinerary
        FOREIGN KEY (ITIN_ID) REFERENCES ITINERARY(ITIN_ID),
    CONSTRAINT fk_itinerarysup_supplier
        FOREIGN KEY (SUP_ID) REFERENCES SUPPLIER(SUP_ID)
);

-- Inserting Sample Data

-- CONSULTANT (5 rows)
INSERT INTO CONSULTANT (CONS_ID, CONS_FNAME, CONS_LNAME, CONS_COMMRATE) VALUES
(1, 'Ethan', 'Fischer', 0.05),
(2, 'Ronan', 'Barthel', 0.05),
(3, 'Zoe', 'Deo', 0.15),
(4, 'Carlos', 'Sanchez', 0.10),
(5, 'Macie', 'Labar', 0.05);

-- CUSTOMER (5 rows)
INSERT INTO CUSTOMER (CUS_ID, CUS_FNAME, CUS_LNAME, CUS_DIETARY_REQ, CONS_ID) VALUES
(1, 'Anakin', 'Skywalker', 'None', 1),
(2, 'Mace', 'Windu', 'Vegan', 2),
(3, 'JarJar', 'Binks', 'Vegetarian', 3),
(4, 'Padme', 'Amidala', 'None', 4),
(5, 'Count', 'Dooku', 'Pescatarian', 5);

-- INQUIRY (5 rows)
INSERT INTO INQUIRY (INQ_ID, INQ_DATE, INQ_BUDGET_MAX, CUS_ID) VALUES
(1, '2026-01-20', 8000.00, 1),
(2, '2026-02-19', 15000.00, 2),
(3, '2026-03-18', 5500.00, 3),
(4, '2026-04-17', 12000.00, 4),
(5, '2026-05-16', 9500.00, 5);

-- GUEST (5 rows)
INSERT INTO GUEST (GUEST_ID, GUEST_AGE, GUEST_IS_CHILD, INQ_ID) VALUES
(1, 34, FALSE, 1),
(2, 29, FALSE, 2),
(3, 7, TRUE, 3),
(4, 42, FALSE, 4),
(5, 11, TRUE, 5);

-- ITINERARY (5 rows)
INSERT INTO ITINERARY (ITIN_ID, ITIN_START_DATE, ITIN_STATUS, CUS_ID) VALUES
(1, '2026-01-15', 'Confirmed', 1),
(2, '2026-02-14', 'Pending', 2),
(3, '2026-03-13', 'Confirmed', 3),
(4, '2026-04-12', 'Draft', 4),
(5, '2026-06-11', 'Confirmed', 5);

-- INVOICE (5 rows)
INSERT INTO INVOICE (INV_ID, INV_AMOUNT, INV_DUE_DATE, ITIN_ID) VALUES
(1, 7800.00, '2026-02-05', 1),
(2, 14250.00, '2026-03-04', 2),
(3, 5100.00, '2026-04-03', 3),
(4, 11500.00, '2026-05-02', 4),
(5, 9200.00, '2026-06-01', 5);

-- DESTINATION (5 rows)
INSERT INTO DESTINATION (DES_ID, DES_NAME, DES_COUNTRY) VALUES
(1, 'Cancun', 'Mexico'),
(2, 'Paris', 'France'),
(3, 'Bali', 'Indonesia'),
(4, 'London', 'England'),
(5, 'Tokyo', 'Japan');

-- SUPPLIER (5 rows)
INSERT INTO SUPPLIER (SUP_ID, SUP_NAME, SUP_TYPE, SUP_HAS_AIRSTRIP, SUP_STAR_RATING, SUP_BASE_COST, DES_ID) VALUES
(1, 'Cancun Beachfront Resort', 'Hotel', FALSE, 5, 320.00, 1),
(2, 'Paris Luxury Transfers', 'Transport', FALSE, 4, 95.00, 2),
(3, 'Bali Treetop Lodge', 'Hotel', TRUE, 4, 210.00, 3),
(4, 'London Boat Tour', 'Tour', TRUE, 3, 450.00, 4),
(5, 'Tokyo Grand Hotel', 'Hotel', FALSE, 5, 280.00, 5);

-- ITINERARY_SUPPLIER (bridge table, 5 rows — each itinerary linked to one supplier)
INSERT INTO ITINERARY_SUPPLIER (ITIN_ID, SUP_ID, BOOKING_DATE) VALUES
(1, 1, '2026-02-24'),
(2, 2, '2026-03-25'),
(3, 3, '2026-04-26'),
(4, 4, '2026-05-27'),
(5, 5, '2026-05-28');