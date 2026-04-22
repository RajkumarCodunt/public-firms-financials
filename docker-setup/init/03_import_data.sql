-- Dimension tables first (no foreign key dependencies)
COPY sectors_dim FROM '/csv-data/sectors_dim.csv' DELIMITER ',' CSV HEADER;
COPY industries_dim FROM '/csv-data/industries_dim.csv' DELIMITER ',' CSV HEADER;
COPY countries_dim FROM '/csv-data/countries_dim.csv' DELIMITER ',' CSV HEADER;

-- Companies dimension (depends on sectors/industries/countries)
COPY companies_dim FROM '/csv-data/companies_dim.csv' DELIMITER ',' CSV HEADER;

-- Fact tables (depend on companies)
COPY balance_sheets_fact FROM '/csv-data/balance_sheets_fact.csv' DELIMITER ',' CSV HEADER;
COPY consolidated_operations_statements_fact FROM '/csv-data/consolidated_operations_statements_fact.csv' DELIMITER ',' CSV HEADER;
COPY cashflow_statements_fact FROM '/csv-data/cashflow_statements_fact.csv' DELIMITER ',' CSV HEADER;
