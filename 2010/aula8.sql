/* Criando o ambiente */
create database if not exists db_loja;
use bd_missoes_loja;

drop table if exists tb_produtos;

create table tb_produtos (
    id_produto int primary key auto_increment,
    nome varchar(100) not null,
    categoria varchar(50) not null,
    preco decimal(10,2) not null,
    estoque int not null
);

/* Missão 1 — Arredondamentos com FLOOR */

# 1. Liste o nome e o preço de cada produto, acrescentando uma coluna com o preço arredondado para baixo:
select
   nome,
   preco,
   floor(preco) as preco_para_baixo
from produtos;

# 2. Cada caixa comporta 6 unidades. Mostre o nome, o estoque e quantas caixas completas podem ser preenchidas:
select
   nome,
   estoque,
   floor(estoque / 6) as caixas_completas
from produtos;

# 3. Quantos kits completos de 4 unidades podem ser montados para cada produto:
select
   nome,
   estoque,
   floor(estoque / 4) as kits_completos
from produtos;

# 4. Preço médio dos produtos de cada categoria, mostrando a média original e o valor arredondado para baixo:
select
   categoria,
   avg(preco) as media_original,
   floor(avg(preco)) as media_para_baixo
from produtos
group by categoria;


/* Missão 2 — Arredondamentos com CEILING */

# 5. Liste o nome e o preço de cada produto, acrescentando uma coluna com o preço arredondado para cima:
select
   nome,
   preco,
   ceiling(preco) as preco_para_cima
from produtos;

# 6. Quantas caixas (6 unidades) serão necessárias para transportar o estoque de cada produto, incluindo a caixa incompleta:
select
   nome,
   estoque,
   ceiling(estoque / 6) as caixas_necessarias
from produtos;

# 7. Comprar 25 unidades de cada produto, com pacotes de 8 unidades. Quantos pacotes por produto:
select
   nome,
   ceiling(25 / 8) as pacotes_necessarios,
   ceiling(25 / 8) * 8 as unidades_compradas
from produtos;

# 8. Nome, preço original, preço arredondado para baixo, para cima e a diferença entre os dois:
select
   nome,
   preco,
   floor(preco) as preco_para_baixo,
   ceiling(preco) as preco_para_cima,
   ceiling(preco) - floor(preco) as diferenca
from produtos;


/* Missão 3 — Filtros de grupos com HAVING */

# 9. Categorias com mais de 3 produtos cadastrados:
select
   categoria,
   count(*) as total_produtos
from produtos
group by categoria
having count(*) > 3;

# 10. Categorias cuja soma das unidades em estoque seja superior a 50:
select
   categoria,
   sum(estoque) as total_estoque
from produtos
group by categoria
having sum(estoque) > 50;

# 11. Categorias cujo preço médio seja maior que R$ 100,00:
select
   categoria,
   avg(preco) as preco_medio
from produtos
group by categoria
having avg(preco) > 100;

# 12. Considerando somente produtos com estoque maior que zero, categorias cujo valor total do estoque ultrapasse R$ 5.000,00:
select
   categoria,
   sum(preco * estoque) as valor_total_estoque
from produtos
where estoque > 0
group by categoria
having sum(preco * estoque) > 5000;


/* Missão 4 — Classificações com CASE */

# 13. Nome e estoque de cada produto, com a classificação de disponibilidade:
select
   nome,
   estoque,
   case
      when estoque = 0 then 'Fora de estoque'
      else 'Disponível'
   end as situacao
from produtos;

# 14. Classifique os produtos conforme a quantidade disponível:
select
   nome,
   estoque,
   case
      when estoque = 0 then 'Esgotado'
      when estoque between 1 and 5 then 'Estoque crítico'
      when estoque between 6 and 20 then 'Estoque moderado'
      else 'Estoque adequado'
   end as classificacao_estoque
from produtos;

# 15. Nome e preço dos produtos, classificados por faixa de preço:
select
   nome,
   preco,
   case
      when preco < 100 then 'Econômico'
      when preco <= 500 then 'Intermediário'
      else 'Premium'
   end as faixa_preco
from produtos;

# 16. Manter pelo menos 20 unidades de cada produto. Nome, estoque atual e quantidade a ser comprada:
select
   nome,
   estoque,
   case
      when estoque >= 20 then 0
      else 20 - estoque
   end as reposicao
from produtos;


/* Desafio final — Relatório de reposição */

# 17. Relatório por categoria (somente categorias com pelo menos 2 produtos), ordenado pelo total de unidades em estoque:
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