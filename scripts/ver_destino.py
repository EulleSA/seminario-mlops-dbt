import duckdb

con = duckdb.connect("dw_seminario.duckdb", read_only=True, config={"storage_compatibility_version": "v1.2.0"})

print("\n=== TABELA FINAL NO DESTINO (analytics.vendas_por_cliente) ===")
con.sql("SELECT * FROM analytics.vendas_por_cliente").show()

con.close()
