# Missões SQL — Funções de Arredondamento, HAVING e CASE

Atividade prática de Banco de Dados II usando a base `bd_loja` (tabela `tb_produtos`, MySQL 8.0+).

## Conteúdo

- Missão 1: arredondamentos com `FLOOR`
- Missão 2: arredondamentos com `CEILING`
- Missão 3: filtros de grupos com `GROUP BY` e `HAVING`
- Missão 4: classificações com `CASE`
- Desafio final: relatório de reposição por categoria

## Desafio final — Relatório de reposição

A consulta agrupa os produtos por categoria e mostra quantidade de produtos, total de unidades em estoque, preço médio (original e arredondado para cima), valor total do estoque e a classificação do estoque. Só entram categorias com pelo menos 2 produtos, ordenadas pelo total de unidades, do menor para o maior.

```sql
select
   categoria,
   count(*) as total_produtos,
   sum(estoque) as total_unidades,
   avg(preco) as preco_medio,
   ceiling(avg(preco)) as preco_medio_para_cima,
   sum(preco * estoque) as valor_total_estoque,
   case
      when sum(estoque) < 20 then 'Reposição urgente'
      when sum(estoque) between 20 and 50 then 'Atenção'
      else 'Estoque confortável'
   end as classificacao_estoque
from produtos
group by categoria
having count(*) >= 2
order by total_unidades asc;
```

### Resultado esperado

| Categoria   | Produtos | Unidades | Preço médio | Valor do estoque | Classificação       |
|-------------|----------|----------|-------------|------------------|---------------------|
| Papelaria   | 4        | 12       | R$ 47,07    | R$ 756,54        | Reposição urgente   |
| Moveis      | 4        | 18       | R$ 532,32   | R$ 8.448,65      | Reposição urgente   |
| Games       | 4        | 25       | R$ 624,92   | R$ 18.698,58     | Atenção             |
| Perifericos | 6        | 84       | —           | —                | Estoque confortável |
| Eletronicos | 6        | 93       | —           | —                | Estoque confortável |
| Acessorios  | 6        | 233      | —           | —                | Estoque confortável |

### Análise

A categoria **Papelaria** deve receber prioridade de reposição. Ela tem o menor estoque total (12 unidades), está classificada como "Reposição urgente" e possui um produto esgotado (Caderno Universitário).

**Móveis** vem logo em seguida, com 18 unidades (também "Reposição urgente") e a Estante Compacta zerada. Como Móveis tem preço médio alto (cerca de R$ 532) e Papelaria tem preço baixo (cerca de R$ 47), repor Papelaria é mais barato e resolve o risco de ruptura mais rápido.

**Games** (25 unidades) fica em "Atenção", e as demais categorias estão com estoque confortável.

## Como executar

1. Execute o script `insert_dados.sql` para criar o banco e popular a tabela.
2. Execute o arquivo com as consultas das missões.
3. Confira o resultado do desafio final com a tabela acima.