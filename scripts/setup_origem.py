import duckdb

con = duckdb.connect("../dw_seminario.duckdb",config={"storage_compatibility_version": "v1.2.0"})

con.execute("CREATE SCHEMA IF NOT EXISTS raw;")
con.execute("""
    CREATE OR REPLACE TABLE raw.clientes AS
    SELECT * FROM read_csv_auto('../dados_origem/clientes.csv');
""")
con.execute("""
    CREATE OR REPLACE TABLE raw.pedidos AS
    SELECT * FROM read_csv_auto('../dados_origem/pedidos.csv');
""")

print("raw.clientes:", con.execute("SELECT COUNT(*) FROM raw.clientes").fetchone()[0], "linhas")
print("raw.pedidos: ", con.execute("SELECT COUNT(*) FROM raw.pedidos").fetchone()[0], "linhas")
con.close()
