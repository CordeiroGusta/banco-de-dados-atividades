/* CREATING THE ENVIROMENT */
create database db_aula11;
use db_aula11;

create table tb_books (
    book_id int not null auto_increment primary key,
    title varchar(75) not null,
    author varchar(60) not null,
    publish_year smallint,
    available boolean
);

show tables from db_aula11;
show columns from tb_books;

/* ETAPA 1 — EXCLUSÃO, LIMPEZA E RECARGA INICIAL */
# A tabela possui dois cadastros do livro “O Cortiço”. Utilize DELETE para remover somente o registro de id = 71, preservando o registro de id = 3
select * from
	tb_books
where title like "%O Cortiço%"; -- the other book id is equal 71

delete from tb_books 
where book_id = 71;

# Após a exclusão específica, utilize TRUNCATE para remover todos os registros restantes da tabela tb_livros, preservando sua estrutura
select * from tb_books;

truncate table tb_books;

# Execute o INSERT fornecido pelo professor para cadastrar novamente os 71 registros originais. Consulte a quantidade de registros para confirmar a carga. A partir desta questão, não esvazie nem recarregue a tabela.
insert into tb_books (book_id, title, author, publish_year, available)
values
    (1, 'Dom Casmurro', 'Machado de Assis', 1899, true),
    (2, 'Memórias Póstumas de Brás Cubas', 'Machado de Assis', 1881, true),
    (3, 'O Cortiço', 'Aluísio Azevedo', 1890, false),
    (4, 'Iracema', 'José de Alencar', 1865, true),
    (5, 'Grande Sertão: Veredas', 'João Guimarães Rosa', 1956, true),
    (6, 'Vidas Secas', 'Graciliano Ramos', 1938, false),
    (7, 'Capitães da Areia', 'Jorge Amado', 1937, true),
    (8, 'O Guarani', 'José de Alencar', 1857, false),
    (9, 'A Hora da Estrela', 'Clarice Lispector', 1977, true),
    (10, 'O Primo Basílio', 'Eça de Queirós', 1878, true),
    (11, 'Os Maias', 'Eça de Queirós', 1888, false),
    (12, 'Cem Anos de Solidão', 'Gabriel García Márquez', 1967, true),
    (13, 'O Amor nos Tempos do Cólera', 'Gabriel García Márquez', 1985, false),
    (14, '1984', 'George Orwell', 1949, true),
    (15, 'A Revolução dos Bichos', 'George Orwell', 1945, true),
    (16, 'O Pequeno Príncipe', 'Antoine de Saint-Exupéry', 1943, false),
    (17, 'O Hobbit', 'J.R.R. Tolkien', 1937, true),
    (18, 'O Senhor dos Anéis', 'J.R.R. Tolkien', 1954, false),
    (19, 'Harry Potter e a Pedra Filosofal', 'J.K. Rowling', 1997, true),
    (20, 'Harry Potter e o Prisioneiro de Azkaban', 'J.K. Rowling', 1999, false),
    (21, 'Dom Quixote', 'Miguel de Cervantes', 1605, true),
    (22, 'A Divina Comédia', 'Dante Alighieri', 1320, false),
    (23, 'Ilíada', 'Homero', -750, true),
    (24, 'Odisséia', 'Homero', -725, true),
    (25, 'Orgulho e Preconceito', 'Jane Austen', 1813, false),
    (26, 'Frankenstein', 'Mary Shelley', 1818, true),
    (27, 'Drácula', 'Bram Stoker', 1897, false),
    (28, 'O Nome da Rosa', 'Umberto Eco', 1980, true),
    (29, 'As Crônicas de Nárnia', 'C.S. Lewis', 1950, false),
    (30, 'O Código Da Vinci', 'Dan Brown', 2003, true),
    (31, 'A Menina que Roubava Livros', 'Markus Zusak', 2005, false),
    (32, 'A Sombra do Vento', 'Carlos Ruiz Zafón', 2001, true),
    (33, 'O Caçador de Pipas', 'Khaled Hosseini', 2003, true),
    (34, 'A Cidade e as Serras', 'Eça de Queirós', 1901, false),
    (35, 'Ensaio sobre a Cegueira', 'José Saramago', 1995, true),
    (36, 'O Processo', 'Franz Kafka', 1925, false),
    (37, 'A Metamorfose', 'Franz Kafka', 1915, true),
    (38, 'Os Miseráveis', 'Victor Hugo', 1862, false),
    (39, 'O Corcunda de Notre-Dame', 'Victor Hugo', 1831, true),
    (40, 'A Arte da Guerra', 'Sun Tzu', -500, false),
    (41, 'O Príncipe', 'Maquiavel', 1532, true),
    (42, 'Os Três Mosqueteiros', 'Alexandre Dumas', 1844, true),
    (43, 'Vinte Mil Léguas Submarinas', 'Júlio Verne', 1870, false),
    (44, 'A Volta ao Mundo em 80 Dias', 'Júlio Verne', 1873, true),
    (45, 'Admirável Mundo Novo', 'Aldous Huxley', 1932, false),
    (46, 'Os Irmãos Karamázov', 'Fiódor Dostoiévski', 1880, true),
    (47, 'Crime e Castigo', 'Fiódor Dostoiévski', 1866, false),
    (48, 'Guerra e Paz', 'Liev Tolstói', 1869, true),
    (49, 'Anna Kariênina', 'Liev Tolstói', 1877, false),
    (50, 'O Estrangeiro', 'Albert Camus', 1942, true),
    (51, 'O Velho e o Mar', 'Ernest Hemingway', 1952, false),
    (52, 'O Sol é para Todos', 'Harper Lee', 1960, true),
    (53, 'O Apanhador no Campo de Centeio', 'J.D. Salinger', 1951, false),
    (54, 'Neuromancer', 'William Gibson', 1984, true),
    (55, 'Duna', 'Frank Herbert', 1965, false),
    (56, 'Fahrenheit 451', 'Ray Bradbury', 1953, true),
    (57, 'O Silmarillion', 'J.R.R. Tolkien', 1977, false),
    (58, 'O Homem Invisível', 'H.G. Wells', 1897, true),
    (59, 'O Médico e o Monstro', 'Robert Louis Stevenson', 1886, false),
    (60, 'Moby Dick', 'Herman Melville', 1851, true),
    (61, 'Inferno', 'Dan Brown', 2013, false),
    (62, 'O Chamado de Cthulhu', 'H.P. Lovecraft', 1928, true),
    (63, 'O Poderoso Chefão', 'Mario Puzo', 1969, false),
    (64, 'A Ilha do Tesouro', 'Robert Louis Stevenson', 1883, true),
    (65, 'Os Contos de Canterbury', 'Geoffrey Chaucer', 1400, false),
    (66, 'A Máquina do Tempo', 'H.G. Wells', 1895, true),
    (67, 'As Vinhas da Ira', 'John Steinbeck', 1939, false),
    (68, 'O Peregrino', 'John Bunyan', 1678, true),
    (69, 'A Insustentável Leveza do Ser', 'Milan Kundera', 1980, true),
    (70, 'O Livro do Desassossego', 'Fernando Pessoa', 1980, false),
    (71, 'O Cortiço', 'Aluísio Azevedo', 1890, false);

select * from tb_books;
select count(*) from tb_books;

/* Etapa 2 — Inserção de novos livros */
# 1. Insira o livro “A Montanha Mágica”, de Thomas Mann, publicado em 1924, utilizando o `id = 72` e marcando-o como disponível.
insert into 
	tb_books (book_id, title, author, publish_year, available)
values
	(72, 'A Montanha Mágica', 'Thomas Mann', 1924, true);

select * from tb_books
where book_id = 72;

# 2. Insira o livro “O Lobo da Estepe”, de Hermann Hesse, publicado em 1927, utilizando o `id = 73` e marcando-o como indisponível.
insert into 
	tb_books (book_id, title, author, publish_year, available)
values
	(73, 'O Lobo da Estepe', 'Hermann Hesse', 1927, false);

select * from tb_books
where book_id = 73;

# 3. Insira o livro “Solaris”, de Stanislaw Lem, publicado em 1961, utilizando o `id = 74`. Omita a coluna `disponivel` para utilizar seu valor padrão. Depois, consulte o registro para verificar a disponibilidade.
insert into 
	tb_books (book_id, title, author, publish_year)
values
	(74, 'Solaris', 'Stanislaw Lem', 1961);
    
select * from 
	tb_books
where book_id = 74; -- 0 = false

# 4. Insira o livro “O Som e a Fúria”, de William Faulkner, publicado em 1929, utilizando o `id = 75` e marcando-o como disponível.
insert into tb_books
	(book_id, title, author, publish_year, available)
values
	(75, 'O Som e a Fúria', 'William Faulkner', 1929, true);
    
 select * from
 	tb_books
where book_id = 75;

# 5. Insira um livro fictício do autor Albert Camus, utilizando o `id = 76`, o título “Horizontes do Amanhã”, o ano de publicação 2020 e a disponibilidade `FALSE`.
insert into tb_books
   (book_id, title, author, publish_year, available)
values
   (76, 'Horizontes do Amanhã', 'Albert Camus', 2020, false);
   
select * from tb_books
where book_id = 76;


/* Etapa 3 — Consultas e análise do catálogo */
# 9.  Conte quantos livros estão disponíveis para empréstimo neste momento:
select
   count(*) as available_books
from tb_books
where available = 1; -- 1 = true

# 10. Liste cada autor e sua quantidade de registros cadastrados. Ordene da maior para a menor quantidade e, em caso de empate, pelo nome do autor em ordem alfabética. Considere os registros duplicados na contagem:
select
	author,
    count(*) as books
from tb_books
group by author
order by books desc;

-- Just to make sure
select * from tb_books
where author like 'Eça de Queirós';

# 11. Encontre o livro ou os livros com o menor ano de publicação da tabela. Utilize uma subquery com `MIN`:
select * from
	tb_books
where publish_year in (select min(publish_year) from tb_books);

# 12. Identifique os autores que possuem mais de dois registros cadastrados. Exiba o nome do autor e a quantidade, utilizando `GROUP BY` e `HAVING`:
select
	author,
    count(*) as books
from tb_books
group by author
having books > 2;

/* Etapa 4 — Atualizações básicas */
# 13. Marque o livro “Dom Casmurro” como indisponível:
select * from -- "Querying" first just to make sure
   tb_books
where title = 'Dom Casmurro'
and available = true; -- id = 1

-- using transactions for good practice
begin;
	update tb_books
    set available = false
    where book_id = 1
    and available = true;
commit;

select * from -- The update was successfull, so changing rollback to commit
   tb_books
where title = 'Dom Casmurro'; -- available = 0 (false)

# 14. Corrija para 1891 o ano de publicação de todos os registros cujo título seja “O Cortiço”, incluindo o cadastro duplicado:
select * from 
   tb_books
where title = "O Cortiço";  -- id´s: 3, 71

begin;
   update tb_books
   set publish_year = 1891
   where book_id in (3, 71);
commit;

# 15. Marque o livro “Vidas Secas”, identificado pelo `id = 6`, como disponível:
select * from
   tb_books
where book_id = 6;

begin;
   update tb_books
   set available = 1
   where book_id = 6;
commit;

# 16. Atualize o nome do autor “George Orwell” para “George Orwell (Verificado)” em todas as suas obras:
select * from
   tb_books
where author like '%George Orwell%';  -- ids: 14, 15

begin;
   update tb_books
   set author = 'George Orwell (Verificado)'
   where book_id in (14, 15);
commit;

# 17. Marque todos os livros do autor Fiódor Dostoiévski como disponíveis:
select * from
   tb_books
where author like '%Fiódor Dostoiévski%'; -- ids: 46, 47

begin;
   update tb_books
   set available = true
   where book_id in (46, 47);
commit;

# 18. Atualize o título do livro com `id = 18` para “O Senhor dos Anéis: A Sociedade do Anel”:
select * from
   tb_books
 where book_id = 18; 

begin;
  update tb_books
  set title = 'O Senhor dos Anéis: A Sociedade do Anel'
  where book_id = 18;
commit;

/* Etapa 5 — Atualizações com filtros e subqueries */
# 19. Marque como indisponíveis os livros da autora J.K. Rowling publicados antes de 1999:
select * from
   tb_books
where author = 'J.K. Rowling'
and publish_year < 1999;

begin;
   update tb_books
   set available = false
   where author = 'J.K. Rowling'
   and publish_year < 1999;
commit;

# 20. Torne disponíveis os livros indisponíveis publicados entre 1950 e 2000, incluindo os limites:
select * from
   tb_books
where available = false
and publish_year between 1950 and 2000;

begin;
   update tb_books
   set available = true
   where available = false
   and publish_year between 1950 and 2000;
commit;

# 21. Marque todos os livros do autor Victor Hugo como indisponíveis, usando subquery no WHERE:
select * from
   tb_books
where book_id in (select book_id from (select book_id from tb_books where author = 'Victor Hugo') as t);

begin;
   update tb_books
   set available = false
   where book_id in (select book_id from (select book_id from tb_books where author = 'Victor Hugo') as t);
commit;

# 22. Torne disponíveis os livros indisponíveis publicados entre 1930 e 1950, usando subquery no WHERE:
select * from
   tb_books
where book_id in (
   select book_id from (
      select book_id from tb_books
      where available = false
      and publish_year between 1930 and 1950
   ) as t
);

begin;
   update tb_books
   set available = true
   where book_id in (
      select book_id from (
         select book_id from tb_books
         where available = false
         and publish_year between 1930 and 1950
      ) as t
   );
commit;

# 23. Marque como disponíveis todos os livros de autores cujo nome contenha "Kafka":
select * from
   tb_books
where author like '%Kafka%';

begin;
   update tb_books
   set available = true
   where author like '%Kafka%';
commit;

# 24. Marque como indisponíveis os livros dos autores Dan Brown, George Orwell (Verificado) e H.G. Wells:
select * from
   tb_books
where author in ('Dan Brown', 'George Orwell (Verificado)', 'H.G. Wells');

begin;
   update tb_books
   set available = false
   where author in ('Dan Brown', 'George Orwell (Verificado)', 'H.G. Wells');
commit;

# 25. Disponibilize todas as obras publicadas de 1930 a 1969, independentemente do status atual:
select * from
   tb_books
where publish_year between 1930 and 1969;

begin;
   update tb_books
   set available = true
   where publish_year between 1930 and 1969;
commit;

# 26. Atualize para "Autor Revisado" o autor de todas as obras cujo nome contenha "Tolstói":
select * from
   tb_books
where author like '%Tolstói%';

begin;
   update tb_books
   set author = 'Autor Revisado'
   where author like '%Tolstói%';
commit;

# 27. Marque como indisponíveis os livros publicados antes de 1950 ou cujo título contenha "Mundo":
select * from
   tb_books
where publish_year < 1950
or title like '%Mundo%';

begin;
   update tb_books
   set available = false
   where publish_year < 1950
   or title like '%Mundo%';
commit;

# 28. Garanta que os livros de IDs 3, 6, 11, 18 e 45 estejam disponíveis:
select * from
   tb_books
where book_id in (3, 6, 11, 18, 45);

begin;
   update tb_books
   set available = true
   where book_id in (3, 6, 11, 18, 45);
commit;

# 29. Acrescente " (Coleção Especial)" ao título dos livros que contenham "Senhor" ou "Nárnia":
select * from
   tb_books
where title like '%Senhor%'
or title like '%Nárnia%';

begin;
   update tb_books
   set title = concat(title, ' (Coleção Especial)')
   where title like '%Senhor%'
   or title like '%Nárnia%';
commit;

select * from
   tb_books
where title like '%(Coleção Especial)%'; -- conferindo o resultado


/* Etapa 6 — Exclusões específicas e com múltiplas condições */

# 30. Exclua o livro "O Código Da Vinci":
select * from
   tb_books
where title = 'O Código Da Vinci';

begin;
   delete from tb_books
   where title = 'O Código Da Vinci';
commit;

# 31. Exclua todos os livros indisponíveis do autor H.G. Wells:
select * from
   tb_books
where author = 'H.G. Wells'
and available = false;

begin;
   delete from tb_books
   where author = 'H.G. Wells'
   and available = false;
commit;

# 32. Remova todos os livros do autor Eça de Queirós:
select * from
   tb_books
where author = 'Eça de Queirós';

begin;
   delete from tb_books
   where author = 'Eça de Queirós';
commit;

# 33. Exclua todos os livros cujo ano de publicação seja menor que zero:
select * from
   tb_books
where publish_year < 0;

begin;
   delete from tb_books
   where publish_year < 0;
commit;

# 34. Remova os livros disponíveis do autor José de Alencar:
select * from
   tb_books
where author = 'José de Alencar'
and available = true;

begin;
   delete from tb_books
   where author = 'José de Alencar'
   and available = true;
commit;

# 35. Remova todos os livros indisponíveis dos autores Victor Hugo e Franz Kafka:
select * from
   tb_books
where author in ('Victor Hugo', 'Franz Kafka')
and available = false;

begin;
   delete from tb_books
   where author in ('Victor Hugo', 'Franz Kafka')
   and available = false;
commit;

# 36. Remova os livros indisponíveis publicados entre 1800 e 1900, incluindo os limites:
select * from
   tb_books
where available = false
and publish_year between 1800 and 1900;

begin;
   delete from tb_books
   where available = false
   and publish_year between 1800 and 1900;
commit;

# 37. Exclua todos os registros indisponíveis publicados antes de 1900:
select * from
   tb_books
where available = false
and publish_year < 1900;

begin;
   delete from tb_books
   where available = false
   and publish_year < 1900;
commit;

# 38. Exclua os livros indisponíveis publicados a partir do ano 2000:
select * from
   tb_books
where available = false
and publish_year >= 2000;

begin;
   delete from tb_books
   where available = false
   and publish_year >= 2000;
commit;


/* Etapa 7 — Exclusão com subquery e coleção temática */

# 39. Exclua todos os livros dos autores que possuem mais de dois registros cadastrados:
select
   author,
   count(*) as books
from tb_books
group by author
having count(*) > 2; -- conferindo os autores antes de excluir

begin;
   delete from tb_books
   where author in (
      select author from (
         select author
         from tb_books
         group by author
         having count(*) > 2
      ) as t
   );
commit;

# 40. Exclua todos os registros cujo autor não contenha "J.K. Rowling":
select * from
   tb_books
where author not like '%J.K. Rowling%';

begin;
   delete from tb_books
   where author not like '%J.K. Rowling%';
commit;

select * from tb_books; -- devem restar somente os 2 livros da J.K. Rowling