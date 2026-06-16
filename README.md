Encontrei dificuldade em tentar criar as tabelas principalmente por conta do envio dos dados que quase sempre causavam alguma incompatibilidade com o tipo selecionado, exemplos desse caso são os campos em que era necessário ser preenchido com a data, por conta disso pesquisei e achei uma possível solução que seria definir como varchar e depois por meio de um update transformar no formato de date/datetime.

Resolvi o problema dos acentos não serem bem formatados, inserindo o banco por meio da codificação UTF-8.
Não encontrei muita dificuldade em queries que consistiam basicamente no uso de algum destes: where, is null, like, not like.
GROUP BY, HAVING, COUNT e CASE me confundiram bastante quanto a sintaxe, principalmente qual deveria ser a ordem de cada um na query, quanto a isso precisei fazer várias pesquisas. 
