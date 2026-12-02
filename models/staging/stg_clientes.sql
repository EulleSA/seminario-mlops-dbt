select
    id as cliente_id,
    nome as nome_cliente,
    lower(email) as email_cliente,
    upper(estado) as estado_cliente
from {{ source('raw', 'clientes') }}