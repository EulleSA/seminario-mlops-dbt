-- Regra de negócio: nenhum pedido pode ter valor menor ou igual a zero.
-- Se retornar 0 linhas, o teste passa!
select
    pedido_id,
    valor
from {{ ref('stg_pedidos') }}
where valor <= 0