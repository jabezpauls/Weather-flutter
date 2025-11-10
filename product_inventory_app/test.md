● To query/view data in SQL, use the SELECT command:

  Basic SQL SELECT syntax:
  SELECT * FROM table_name;

  Common SELECT commands:

  -- View all records from a table
  SELECT * FROM products;

  -- View specific columns
  SELECT name, quantity FROM products;

  -- View with conditions
  SELECT * FROM products WHERE quantity < 5;

  -- Count records
  SELECT COUNT(*) FROM products;

  -- View with ordering
  SELECT * FROM products ORDER BY price DESC;

  -- View distinct values
  SELECT DISTINCT name FROM products;

  For SQLite (your Flutter app uses this):

  To access your SQLite database from command line:

  # Open the database
  sqlite3 ~/.local/share/your_app/products.db

  # Then run queries like:
  sqlite> SELECT * FROM products;
  sqlite> SELECT COUNT(*) FROM products;
  sqlite> .tables  # List all tables
  sqlite> .schema products  # View table structure
  sqlite> .quit  # Exit

  For your Product Inventory app, the database is stored in the application documents directory.
  On Linux:
  sqlite3 ~/.local/share/gvfs-metadata/your_app_package/products.db

  Or check the app's data directory:
  ls ~/.local/share/

  Are you looking to inspect the data in your product inventory app's database?

