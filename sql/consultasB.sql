-- --------- PARTE A ------------- -- 
-- CONSULTA 01:
SELECT	e.nome,
		e.id_regiao AS origem_especie
		
FROM especie e
WHERE e.raridade = 'LENDARIA'
ORDER BY e.nome ASC;


-- CONSULTA 02:
SELECT	g.nome AS nome_golpe,
		g.poder,
		g.precisao

FROM golpe g
WHERE g.poder BETWEEN 80 AND 120
AND g.categoria = 'ESPECIAL'
ORDER BY g.poder DESC, g.nome ASC;


-- CONSULTA 03:
SELECT	t.nome AS tornenio,
		t.data_inicio,
		t.data_fim,
		t.premiacao

FROM torneio t
WHERE t.data_inicio >= '2026-01-01'
  AND t.premiacao > 12000
ORDER BY t.premiacao DESC;


-- CONSULTA 04:
SELECT	p.id_pokemon AS identificador,
		p.apelido,
		p.nivel,
		p.experiencia

FROM pokemon p
WHERE p.nivel = 100 
   OR p.experiencia > 188000
ORDER BY p.nivel DESC, p.experiencia DESC;


-- CONSULTA 05
SELECT	b.id_batalha AS identificador_batalha,
		t.nome AS torneio,
		b.data_hora,
		b.duracao_segundos

FROM batalha b
JOIN torneio t ON t.id_torneio = b.id_torneio
WHERE b.fase = 'FINAL'
  AND b.situacao = 'CONCLUIDA'
  AND b.duracao_segundos BETWEEN 600 AND 900
ORDER BY b.duracao_segundos DESC;


-- CONSULTA 06
SELECT	g.id_golpe AS identificador,
		g.categoria,
		g.poder,
		g.precisao

FROM golpe g
WHERE NOT g.categoria = 'STATUS'
  AND g.precisao < 70
ORDER BY g.precisao ASC;


-- CONSULTA 07
SELECT *

FROM treinador t
WHERE t.data_cadastro >= '2024-03-01'
  AND t.data_cadastro < '2024-04-01'
ORDER BY t.data_cadastro, t.nome;

-- --------- PARTE B ------------- -- 
-- CONSULTA 08
SELECT  COUNT(*)      AS total_pokemons,  
        MAX(p.nivel)  AS nivel_max,       
        MIN(p.nivel)  AS nivel_min,       
        AVG(p.nivel)  AS nivel_medio      
FROM pokemon p;                           


-- CONSULTA 09
SELECT COUNT(*) AS qtd_master_ball
FROM captura c
WHERE c.metodo = 'MASTER_BALL'
  AND c.data_captura >= '2026-01-01';


-- CONSULTA 10
SELECT	COUNT(*) AS qtde_torneios,
		SUM(t.premiacao) AS soma_premiacoes,
		MAX(t.premiacao) AS premiacao_max,
		MIN(t.premiacao) AS premiacao_min,
		AVG(t.premiacao) AS media_premiacoes

FROM torneio t
WHERE t.data_fim >= '2025-01-01' 
  AND t.data_fim < '2026-01-01';



-- CONSULTA 11
SELECT	COUNT(*) AS qtde_eventos,
		SUM(e.dano) AS soma_danos,
		AVG(e.dano) AS dano_medio,
		MAX(e.dano) AS dano_maximo

FROM evento_batalha e
WHERE e.foi_critico = 'TRUE';


-- CONSULTA 12
SELECT DISTINCT c.metodo 

FROM captura c
WHERE c.id_regiao = 1
  AND c.data_captura >= '2026-01-01'
ORDER BY c.metodo;


-- -------- PARTE C -------- -- 
-- CONSULTA 13
SELECT	e.raridade,
		COUNT(e.raridade)

FROM especie e
GROUP BY e.raridade
ORDER BY COUNT(e.raridade) DESC;


-- CONSULTA 14
SELECT	g.categoria,
		COUNT(g.categoria) AS qtde_golpes,
		AVG(g.poder) AS poder_medio,
		MAX(g.poder) AS poder_maximo
		
FROM golpe g
WHERE g.poder > 0
GROUP BY g.categoria;


-- CONSULTA 15
SELECT	c.id_regiao,
		COUNT(c.id_regiao) AS qtde_capturas
		
FROM captura c
WHERE c.data_captura >= '2025-01-01'
  AND c.data_captura < '2026-01-01'
GROUP BY c.id_regiao
HAVING COUNT(c.id_regiao) > 157;


-- CONSULTA 16
SET search_path TO liga_pokemon;

SELECT  b.situacao,                          
        COUNT(*) AS qtde_batalhas,  
        AVG(b.duracao_segundos) AS duracao_media  
FROM batalha b
GROUP BY b.situacao;           


-- CONSULTA 17
SELECT	p.id_treinador AS treinador,
		COUNT(p.id_treinador) AS qtde_pokemons,
		AVG(p.nivel) AS nivel_medio

FROM pokemon p
GROUP BY p.id_treinador
HAVING AVG(p.nivel) > 50
ORDER BY AVG(p.nivel) DESC;


-- CONSULTA 18
SELECT	b.fase,
		COUNT(b.fase) AS qtde_batalhas,
		MAX(b.duracao_segundos) AS duracao_maxima,
		MIN(b.duracao_segundos) AS duracao_minima

FROM batalha b
WHERE b.situacao = 'CONCLUIDA'
GROUP BY b.fase
HAVING COUNT(b.fase) > 200;


-- ---------- PARTE D --------- --
-- CONSULTA 19 
SELECT	e.nome AS especie,
		r.nome AS regiao

FROM especie AS e, regiao AS r
WHERE e.raridade = 'RARA' 
  AND e.id_regiao = r.id_regiao
ORDER BY r.nome, e.nome;

-- CONSULTA 20
SELECT	g.nome AS golpe,
		e.nome AS nome_tipo,
		g.categoria,
		g.poder

FROM golpe g
JOIN tipo e ON g.id_tipo = e.id_tipo
WHERE g.poder >= 140
ORDER BY g.poder DESC;


-- CONSULTA 21
SELECT nome AS tipo,           
       COUNT(*) AS qtde_especies  

FROM tipo
NATURAL JOIN especie_tipo                   
GROUP BY nome                               
ORDER BY qtde_especies DESC;                


-- CONSULTA 22
SET search_path TO liga_pokemon;

SELECT r.nome AS regiao,          
       COUNT(*) AS qtde_especies   

FROM especie e
INNER JOIN regiao r ON e.id_regiao = r.id_regiao    
GROUP BY r.nome                         
ORDER BY qtde_especies DESC;            


-- CONSULTA 23
SELECT	t.id_treinador,
		t.nome AS treinador,
		COUNT(i.id_treinador) AS qtde_inscricoes

FROM treinador t
LEFT JOIN inscricao i ON i.id_treinador = t.id_treinador
WHERE t.id_regiao = 8
GROUP BY t.id_treinador, t.nome;


-- CONSULTA 24
SELECT  e.nome AS equipe,
        COUNT(i.id_equipe) AS qtde_inscricoes   

FROM inscricao i
RIGHT JOIN equipe e ON i.id_equipe = e.id_equipe 
WHERE e.id_treinador BETWEEN 1 AND 3             
GROUP BY e.id_equipe, e.nome;


-- CONSULTA 25 
SELECT	b.id_batalha AS batalha,
		b.fase,
		tr.nome AS treinador,
		pb.resultado

FROM torneio t
JOIN batalha b ON b.id_torneio = t.id_torneio
JOIN participacao_batalha pb ON pb.id_batalha = b.id_batalha
JOIN inscricao i ON i.id_inscricao = pb.id_inscricao
JOIN treinador tr ON tr.id_treinador = i.id_treinador
WHERE t.nome = 'Torneio da Liga 02'
  AND b.situacao = 'CONCLUIDA';


-- CONSULTA 26
SELECT	r.nome AS regiao, 
		COUNT(t.id_regiao) AS qtde_torneios,
		SUM(t.premiacao) AS soma_premiacoes

FROM torneio t
JOIN regiao r ON t.id_regiao = r.id_regiao
GROUP BY t.id_regiao, r.nome
HAVING SUM(t.premiacao) > 40000
ORDER BY r.nome;


-- CONSULTA 27
SELECT	g.nome AS golpe,
		COUNT(e.id_golpe) AS qtde_execucoes,
		SUM(e.dano) AS dano_total

FROM golpe g
JOIN evento_batalha e ON e.id_golpe = g.id_golpe
GROUP BY e.id_golpe, g.nome
HAVING COUNT(e.id_golpe) >= 900
ORDER BY qtde_execucoes;


-- CONSULTA 28
SELECT	p.id_pokemon AS pokemon,
		p.apelido,
		e.nome AS especie,
		p.nivel,
		eq.data_entrada

FROM pokemon p
JOIN especie e ON e.id_especie = p.id_especie
JOIN equipe_pokemon eq ON eq.id_pokemon = p.id_pokemon
JOIN equipe equ ON equ.id_equipe = eq.id_equipe
WHERE equ.nome = 'Equipe principal 1'
ORDER BY p.nivel DESC;


-- --------- PARTE E ---------- -- 
-- CONSULTA 29
SELECT	g.nome AS golpe,
		g.poder

FROM golpe g
WHERE g.poder > (SELECT g2.poder
				 FROM golpe g2
				 WHERE g2.nome = 'Brasas');


-- CONSULTA 30
SELECT	b.id_batalha AS identificador,
		b.fase 

FROM batalha b
WHERE b.duracao_segundos > (SELECT AVG(b2.duracao_segundos)
							FROM batalha b2
							)
  AND b.situacao = 'CONCLUIDA';


-- CONSULTA 31
SELECT	g.nome AS golpe,
		g.precisao,
		g.poder

FROM golpe g
WHERE g.categoria = 'FISICO'
  AND g.precisao = (SELECT MIN(g2.precisao)
  					FROM golpe g2
					WHERE g2.categoria = 'FISICO');


-- CONSULTA 32
SET search_path TO liga_pokemon;

SELECT  e.nome,
        e.raridade
FROM especie e
WHERE e.id_especie IN (
        SELECT et.id_especie
        FROM especie_tipo et
        WHERE et.id_tipo IN (SELECT t.id_tipo
    						 FROM tipo t
        					 WHERE t.nome = 'Dragao'     
        					 ));


-- CONSULTA 33
SELECT	g.nome AS golpe,
		g.categoria AS categoria,
		g.poder AS poderes_nao_usados
		
FROM golpe g
WHERE g.id_golpe NOT IN (SELECT e.id_golpe 
					 FROM evento_batalha e);


-- CONSULTA 34
SELECT t.nome AS tipo

FROM tipo t
WHERE t.id_tipo NOT IN (SELECT g.id_tipo
                        FROM golpe g
                        WHERE g.categoria = 'STATUS'
                          AND g.id_tipo IS NOT NULL);



-- CONSULTA 35
SELECT	g.nome AS golpe,
		g.poder

FROM golpe g
WHERE g.categoria = 'FISICO'
  AND g.poder > ANY (SELECT g2.poder
                     FROM golpe g2
                     JOIN tipo t ON t.id_tipo = g2.id_tipo
                     WHERE g2.categoria = 'ESPECIAL'
                       AND t.nome = 'Fogo');



-- CONSULTA 36
SELECT	g.nome AS golpe,
		g.poder

FROM golpe g
WHERE g.categoria = 'FISICO'
  AND g.poder IN (SELECT g2.poder
                     FROM golpe g2
                     JOIN tipo t ON t.id_tipo = g2.id_tipo
                     WHERE g2.categoria = 'ESPECIAL'
                       AND t.nome = 'Fogo');



-- CONSULTA 37
SELECT	p.id_pokemon AS identificador,
		p.apelido,
		t.nome AS treinador,
		p.nivel

FROM pokemon p
JOIN treinador t ON t.id_treinador = p.id_treinador
WHERE p.nivel > ALL(SELECT p2.nivel
					FROM pokemon p2
					WHERE p2.id_treinador = 27);



-- CONSULTA 38
SELECT  t.nome,
        t.cidade

FROM treinador t
WHERE t.id_treinador IN (SELECT i.id_treinador
                         FROM inscricao i
                         WHERE i.id_torneio IN (SELECT tor.id_torneio
                                                 FROM torneio tor
                                                 WHERE tor.nome = 'Torneio da Liga 35'));



-- ---------- PARTE D ---------- -- 
-- CONSULTA 39 
SELECT	g.nome AS golpe,
		g.id_tipo,
		g.poder

FROM golpe g
WHERE g.poder > (SELECT AVG(g2.poder)
				 FROM golpe g2
				 WHERE g2.id_tipo = g.id_tipo);



-- CONSULTA 40
SELECT	t.nome AS torneio,
		b.id_batalha AS batalha,
		b.fase,
		b.duracao_segundos

FROM torneio t
JOIN batalha b ON b.id_torneio = t.id_torneio
WHERE b.duracao_segundos = (SELECT MAX(b2.duracao_segundos)
							FROM batalha b2
							WHERE b2.id_torneio = b.id_torneio)
ORDER BY t.nome;


-- CONSULTA 41
SELECT	p.id_pokemon AS pokemon

FROM treinador t
JOIN pokemon p ON p.id_treinador = t.id_treinador
WHERE t.id_treinador BETWEEN 1 AND 5
  AND p.nivel = (SELECT MIN(p2.nivel)
  				 FROM pokemon p2
				 WHERE p2.id_treinador = p.id_treinador);


-- CONSULTA 42
SET search_path TO liga_pokemon;

SELECT  t.nome

FROM tipo t
WHERE EXISTS (SELECT 1
              FROM especie_tipo e
              JOIN especie es ON es.id_especie = e.id_especie
              WHERE e.id_tipo = t.id_tipo
                AND es.raridade = 'LENDARIA');



-- CONSULTA 43
SELECT e.id_equipe

FROM equipe e
WHERE e.id_equipe <= 120
  AND NOT EXISTS (SELECT 1
                  FROM inscricao i
                  WHERE i.id_equipe = e.id_equipe);



-- CONSULTA 44
SELECT DISTINCT e.nome     

FROM pokemon p
JOIN especie e ON p.id_especie = e.id_especie  
WHERE p.id_treinador = 1                       
  AND NOT EXISTS (SELECT *
                  FROM pokemon p2
                  WHERE p2.id_treinador = 2
                    AND p2.id_especie = p.id_especie);


-- CONSULTA 45
SELECT r.nome   AS regiao,
       COUNT(*) AS qtd_especies

FROM especie e
JOIN regiao r ON r.id_regiao = e.id_regiao
GROUP BY r.id_regiao, r.nome
HAVING COUNT(*) >= ALL (SELECT COUNT(*)
    					FROM especie
    					GROUP BY id_regiao
						);



-- CONSULTA 46
SELECT t.nome   AS treinador,
       COUNT(*) AS vitorias
	    
FROM batalha b
JOIN treinador t ON t.id_treinador = b.id_vencedor
WHERE b.id_vencedor <> 1
GROUP BY t.id_treinador, t.nome
HAVING COUNT(*) >= ALL (SELECT COUNT(*)
    					FROM batalha
					    WHERE id_vencedor <> 1
    					GROUP BY id_vencedor
						);



-- CONSULTA 47
SELECT COUNT(*) AS qtd_antes
FROM golpe
WHERE categoria = 'STATUS'
  AND precisao < 75;


UPDATE golpe
SET precisao = 100
WHERE categoria = 'STATUS'
  AND precisao < 75;


SELECT COUNT(*) AS qtd_restante
FROM golpe
WHERE categoria = 'STATUS'
  AND precisao < 75;



-- CONSULTA 48
INSERT INTO regiao (nome, clima)
VALUES ('Paldea', 'Arido')
RETURNING id_regiao;          

SELECT	id_regiao,
		nome,	
		clima

FROM regiao
WHERE nome = 'Paldea';

INSERT INTO treinador (nome, cidade, data_cadastro, id_regiao)
VALUES ('Treinador Paldea',
    	'Mesagoza',
    	DATE '2026-11-01',
    	(SELECT id_regiao FROM regiao WHERE nome = 'Paldea')
		);

SELECT	t.nome, 
		t.cidade, 
		t.data_cadastro, 
		r.nome AS regiao

FROM treinador t
JOIN regiao r ON r.id_regiao = t.id_regiao
WHERE t.nome = 'Treinador Paldea';


-- CONSULTA 49
SELECT	b.id_batalha, 
		b.id_torneio, 
		b.situacao

FROM batalha b
WHERE b.situacao = 'AGENDADA'
  AND b.id_torneio IN (SELECT t.id_torneio
      				   FROM torneio t
      				   WHERE t.data_inicio >= DATE '2026-01-01'
  					  );


UPDATE batalha
SET situacao = 'CANCELADA'
WHERE situacao = 'AGENDADA'
  AND id_torneio IN (SELECT id_torneio
      			     FROM torneio
      				 WHERE data_inicio >= DATE '2026-01-01'
 					 );

SELECT COUNT(*) AS agendadas_restantes

FROM batalha
WHERE situacao = 'AGENDADA'
  AND id_torneio IN (SELECT id_torneio
      				 FROM torneio
      				 WHERE data_inicio >= DATE '2026-01-01'
 					 );



-- CONSULTA 50	
--O DELETE falharia porque, mesmo sem Pokémon, esses treinadores ainda têm equipes cadastradas no nome deles. 
SELECT	e.id_equipe, 
		e.nome, 
		e.id_treinador

FROM equipe e
WHERE e.id_treinador NOT IN (SELECT p.id_treinador
    						 FROM pokemon p
    						 WHERE p.id_treinador IS NOT NULL
							 );

DELETE FROM equipe
WHERE id_treinador NOT IN (SELECT id_treinador
        					FROM pokemon
    						WHERE id_treinador IS NOT NULL
							);

SELECT COUNT(*) AS restantes

FROM equipe
WHERE id_treinador NOT IN (SELECT id_treinador
    						FROM pokemon
   							 WHERE id_treinador IS NOT NULL
							);