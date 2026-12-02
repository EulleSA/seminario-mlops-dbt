with clientes as (
    select * from {{ ref('stg_clientes') }}
),

pedidos_concluidos as (
    select * from {{ ref('stg_pedidos') }}
    where status = 'concluido'
)

select
    c.cliente_id,
    c.nome_cliente,
    c.estado_cliente,
    count(p.pedido_id) as total_pedidos,
    coalesce(sum(p.valor), 0) as valor_total_gasto,
    round(coalesce(avg(p.valor), 0), 2) as ticket_medio
from clientes c
left join pedidos_concluidos p
    on c.cliente_id = p.cliente_id
group by
    c.cliente_id,
    c.nome_cliente,
    c.estado_cliente
order by
    valor_total_gasto desc