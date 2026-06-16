CREATE DATABASE IF NOT EXISTS db_cnh_social;
USE  db_cnh_social;
CREATE TABLE tb_inscricoes_cnh_social(
cpf VARCHAR(14) PRIMARY KEY,
nis VARCHAR(11),
data_nascimento VARCHAR(30),
nome_completo VARCHAR(255),
endereco VARCHAR(255),
numero VARCHAR(40),
complemento VARCHAR(255),
bairro VARCHAR(255),
cep VARCHAR(9),  
cidade VARCHAR(255),
estado VARCHAR(2),
telefone VARCHAR(18),
email VARCHAR(255),
categoria_desejada VARCHAR(255),
eh_pcd BOOLEAN,
numero_protocolo VARCHAR(14),
created_at VARCHAR(50),
updated_at VARCHAR(50),
status_email BOOLEAN,
data_email VARCHAR(50)
);

UPDATE tb_inscricoes_cnh_social SET 
	data_nascimento = STR_TO_DATE(data_nascimento, '%d/%m/%Y'),
	created_at = STR_TO_DATE(created_at, '%d/%m/%Y %H:%i'),
	updated_at = STR_TO_DATE(updated_at, '%d/%m/%Y %H:%i');

UPDATE tb_inscricoes_cnh_social SET 
data_email = STR_TO_DATE(data_email, '%d/%m/%Y %H:%i') WHERE data_email <> '\\N'; 

-- 5. Listar todos
SELECT * FROM tb_inscricoes_cnh_social;

-- 6. Consultar nome, cpf, cidade e categoria
SELECT nome_completo, cpf, cidade, categoria_desejada FROM tb_inscricoes_cnh_social;

-- 7. Listar candidatos em Slz
SELECT * FROM tb_inscricoes_cnh_social WHERE cidade = "São Luís";

-- 8. Categoria B
SELECT * FROM tb_inscricoes_cnh_social WHERE categoria_desejada = "B";

-- 9. PCD
SELECT * FROM tb_inscricoes_cnh_social WHERE eh_pcd = 1;

-- 10. Email enviado
SELECT * FROM tb_inscricoes_cnh_social where status_email = 1;

-- 11. Ordem alfabetica
SELECT * FROM tb_inscricoes_cnh_social ORDER BY nome_completo ASC;

-- 12. Nascidos a partir de 2000
SELECT * FROM tb_inscricoes_cnh_social WHERE data_nascimento > '2000-01-01' ORDER BY data_nascimento ASC;

-- 13. Maiores de idade
SELECT * FROM tb_inscricoes_cnh_social WHERE data_nascimento <= '2008-6-16' ORDER BY data_nascimento DESC; 

-- 14. Users cadastrados no dia 03/10/2025
SELECT * FROM tb_inscricoes_cnh_social WHERE created_at >= '2025-10-03 00:00:00' AND created_at < '2025-10-04 00:00:00' ORDER BY created_at DESC; 

-- 15. Receberam email dia 06/10/2025
SELECT * FROM tb_inscricoes_cnh_social WHERE data_email >= '2025-10-06 00:00:00' AND data_email < '2025-10-07 00:00:00' ORDER BY data_email DESC;

-- 16. Nome, nascimento, idade aprox. de cada candidato
SELECT nome_completo, data_nascimento, FLOOR(DATEDIFF(CURDATE(), data_nascimento) /365) as idade FROM tb_inscricoes_cnh_social;

-- 17. Candidatos por cidade
SELECT cidade, COUNT(*) AS Total_de_Pessoas FROM tb_inscricoes_cnh_social GROUP BY cidade ORDER BY Total_de_Pessoas DESC;

-- 18. Candidatos por bairro
SELECT bairro, COUNT(*) AS Total_de_Pessoas FROM tb_inscricoes_cnh_social GROUP BY bairro ORDER BY Total_de_Pessoas DESC;

-- 19. Candidatos por categoria desejada
SELECT categoria_desejada, COUNT(*) AS Total_de_Pessoas FROM tb_inscricoes_cnh_social GROUP BY categoria_desejada;

-- 20. Quant. emails enviados e não enviados
SELECT status_email, COUNT(*) AS Total_de_Pessoas FROM tb_inscricoes_cnh_social GROUP BY status_email;

-- 21. Pcd ou não
SELECT eh_pcd, COUNT(*) AS Total_de_Pessoas FROM tb_inscricoes_cnh_social GROUP BY eh_pcd;

-- 22. Cpf duplicado
SELECT cpf, COUNT(*) AS Pessoas_Mesmo_CPF FROM tb_inscricoes_cnh_social GROUP BY cpf having COUNT(*) >1;

-- 23. Nis duplicado
SELECT nis, COUNT(*) AS Pessoas_Mesmo_Nis FROM tb_inscricoes_cnh_social GROUP BY nis having COUNT(*) >1;

-- 24. Numero Protocolo Duplicado
SELECT numero_protocolo, COUNT(*) AS Pessoas_Mesmo_Protocolo FROM tb_inscricoes_cnh_social GROUP BY numero_protocolo having COUNT(*) >1;

-- 25. Telefone vazio ou inválido
SELECT * from tb_inscricoes_cnh_social WHERE telefone IS NULL OR telefone NOT LIKE '(__)_______-____';

-- 26. Email vazio ou sem @
SELECT * FROM tb_inscricoes_cnh_social WHERE email IS NULL OR email NOT LIKE '%@%';

-- 27. Cep fora do padrao
SELECT * FROM tb_inscricoes_cnh_social WHERE cep IS NULL OR cep NOT LIKE '_____-___';

-- 28. Nome, CPF, cidade, bairro, categoria, status_email com case
SELECT nome_completo, CPF, cidade, bairro, categoria_desejada, status_email, 
CASE status_email 
	WHEN 1 then 'Email Enviado'
	WHEN 0 then 'Email não enviado'
END AS SituacaoEmail FROM tb_inscricoes_cnh_social;

-- 29. Relatorio por cidade tendo Total_Inscritos, Total_PCD, Total_Emails
SELECT cidade, COUNT(*) AS Total_Inscritos, COUNT(CASE WHEN eh_pcd =1 then 1 end) AS Total_PCD, COUNT(CASE WHEN status_email = 1 then 1 end) AS Total_Emails FROM tb_inscricoes_cnh_social GROUP BY cidade;

-- 30. Candidatos prioritários, PCD, maior de idade, email enviado e categoria preenchida
SELECT * FROM tb_inscricoes_cnh_social WHERE eh_pcd = 1 AND data_nascimento <= '2008-6-16' AND status_email = 1 AND (categoria_desejada = 'A' OR categoria_desejada = 'B');
