select
    id as pedido_id,
    cliente_id,
    cast(data_pedido as date) as data_pedido,
    lower(status) as status,
    cast(valor as double)  as valor
from {{ source('raw', 'pedidos') }}