# Liga Pokémon — Consultas SQL

70 consultas em **PostgreSQL** sobre um banco de dados de treinadores, capturas, golpes e torneios Pokémon, divididas em duas listas: da seleção simples com `WHERE` até divisão relacional, `ROLLUP` e comandos de modificação de dados (`INSERT`, `UPDATE`, `DELETE`).

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-14%2B-336791?logo=postgresql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-consultas-orange)

---

## Sobre o projeto

Este repositório reúne o modelo relacional **Liga Pokémon** (esquema + carga de dados fictícios) e as consultas que desenvolvi sobre ele para praticar SQL:

- **Lista A** — 20 consultas: junções, agregações, subconsultas, operadores de conjunto e agrupamentos avançados.
- **Lista B** — 50 consultas organizadas por tema, do básico (filtros e agregação) até subconsultas correlacionadas e modificação de dados.

## Estrutura

```
sql/
├── 01_criacao_liga_pokemon.sql   # esquema: 19 tabelas, chaves e restrições
├── 02_carga_liga_pokemon.sql     # carga de dados fictícios e reproduzíveis
├── consultasA.sql                # Lista A: 20 consultas
└── consultasB.sql                # Lista B: 50 consultas
docs/
└── der-liga-pokemon.png          # diagrama entidade-relacionamento (DER lógico)
```

## O modelo de dados

O schema `liga_pokemon` tem 19 tabelas organizadas em 5 blocos:

| Bloco | Tabelas |
|---|---|
| Mundo Pokémon | `regiao`, `especie`, `tipo`, `especie_tipo`, `evolucao` |
| Treinadores e capturas | `treinador`, `pokemon`, `captura` |
| Golpes | `golpe`, `especie_golpe`, `pokemon_golpe` |
| Equipes | `equipe`, `equipe_pokemon` |
| Torneios e batalhas | `torneio`, `inscricao`, `batalha`, `participacao_batalha`, `uso_pokemon`, `evento_batalha` |

![DER lógico da Liga Pokémon](docs/der-liga-pokemon.png)

**Volume da carga:** 8 regiões · 250 espécies · 18 tipos · 120 treinadores · 1.500 Pokémons · 120 golpes · 200 equipes · 35 torneios · 700 inscrições · 1.000 batalhas · 2.000 participações · 6.000 usos de Pokémon · 30.000 eventos de batalha.

## Como rodar

Requisito: PostgreSQL 14 ou superior.

```bash
createdb liga
psql -d liga -f sql/01_criacao_liga_pokemon.sql
psql -d liga -f sql/02_carga_liga_pokemon.sql
psql -d liga -f sql/consultasA.sql
psql -d liga -f sql/consultasB.sql
```

Também dá para abrir os arquivos no pgAdmin ou DBeaver e executar na mesma ordem.

> ⚠️ O script `01` apaga e recria o schema `liga_pokemon`. O `02` deve ser executado uma única vez sobre o schema vazio.
>
> ⚠️ As consultas 47 a 50 da Lista B **alteram os dados** (`UPDATE`, `INSERT`, `DELETE`). Para voltar ao estado original, rode `01` e `02` de novo.

## Lista A — 20 consultas

| # | O que responde | Conceitos |
|---|---|---|
| 1 | Pokémons de nível ≥ 50 que têm treinador | `JOIN`, `WHERE`, `ORDER BY` |
| 2 | Combinações de região do treinador × tipo do Pokémon | `DISTINCT`, múltiplos `JOIN` |
| 3 | Total de Pokémons por treinador e quantos têm nível ≥ 40 | `LEFT JOIN`, `COUNT ... FILTER` |
| 4 | Capturas realizadas em 2025 | `JOIN`, filtro por intervalo de datas |
| 5 | Treinadores com ≥ 5 espécies distintas e nível médio > 30 | `COUNT DISTINCT`, `AVG`, `HAVING` |
| 6 | Torneios com ≥ 10 batalhas concluídas e % de empates | `FILTER`, `ROUND`, `HAVING` |
| 7 | Pokémons acima da média da própria espécie | Subconsulta correlacionada |
| 8 | Golpe mais forte de cada categoria | Subconsulta correlacionada com `MAX` |
| 9 | Evoluções: origem, destino, nível mínimo e item | Auto-relacionamento (2× `especie`) |
| 10 | Golpe mais forte de cada categoria (outra forma) | `> ALL` |
| 11 | Treinadores com ≥ 10 batalhas e mais de 70% de vitórias | `FILTER`, `HAVING` com expressão |
| 12 | Espécies com Pokémon cadastrado que nunca foi usado em batalha | `EXISTS` / `NOT EXISTS` |
| 13 | Pokémons acima da média global de nível | Subconsulta escalar |
| 14 | Treinadores que já capturaram em Kanto | `IN` com subconsulta |
| 15 | Treinadores que têm Pokémons de **todos** os tipos de Kanto | Divisão relacional (`NOT EXISTS` duplo) |
| 16 | Evoluções do Charmander em 1 e 2 etapas | `UNION`, auto-junção de `evolucao` |
| 17 | Dono(s) do Pokémon de maior nível | Subconsulta com `MAX` |
| 18 | Regiões com ≥ 20 capturas e data da última | Subconsulta no `FROM` |
| 19 | Pokémons por região e raridade, com subtotais | `ROLLUP`, `GROUPING` |
| 20 | Treinadores com mais Pokémons que a média | Subconsulta aninhada no `HAVING` |

## Lista B — 50 consultas

### Seleção e filtros (1–7)

| # | O que responde | Conceitos |
|---|---|---|
| 1 | Espécies lendárias e sua região de origem | `WHERE`, `ORDER BY` |
| 2 | Golpes especiais com poder entre 80 e 120 | `BETWEEN`, `AND` |
| 3 | Torneios a partir de 2026 com premiação > 12.000 | Filtro por data |
| 4 | Pokémons de nível 100 ou com mais de 188.000 de experiência | `OR` |
| 5 | Finais concluídas com duração entre 10 e 15 minutos | `JOIN`, `BETWEEN` |
| 6 | Golpes que não são de STATUS com precisão < 70 | `NOT` |
| 7 | Treinadores cadastrados em março de 2024 | Intervalo de datas |

### Funções de agregação (8–12)

| # | O que responde | Conceitos |
|---|---|---|
| 8 | Total de Pokémons e nível máximo, mínimo e médio | `COUNT`, `MAX`, `MIN`, `AVG` |
| 9 | Capturas com Master Ball desde 2026 | `COUNT` com filtro |
| 10 | Quantidade, soma, máximo, mínimo e média das premiações de 2025 | `SUM`, `AVG` |
| 11 | Eventos de golpe crítico: quantidade e dano total, médio e máximo | Agregação com filtro booleano |
| 12 | Métodos de captura usados na região 1 em 2026 | `DISTINCT` |

### Agrupamento (13–18)

| # | O que responde | Conceitos |
|---|---|---|
| 13 | Quantidade de espécies por raridade | `GROUP BY` |
| 14 | Golpes por categoria: quantidade, poder médio e máximo | `GROUP BY` + `WHERE` |
| 15 | Regiões com mais de 157 capturas em 2025 | `HAVING` |
| 16 | Batalhas por situação e duração média | `GROUP BY` |
| 17 | Treinadores com nível médio dos Pokémons > 50 | `HAVING AVG` |
| 18 | Fases com mais de 200 batalhas concluídas e suas durações | `WHERE` + `HAVING` |

### Junções (19–28)

| # | O que responde | Conceitos |
|---|---|---|
| 19 | Espécies raras e o nome da região | Junção no `WHERE` |
| 20 | Golpes com poder ≥ 140 e seu tipo | `JOIN` |
| 21 | Quantidade de espécies por tipo | `NATURAL JOIN` |
| 22 | Quantidade de espécies por região | `INNER JOIN` + `GROUP BY` |
| 23 | Inscrições dos treinadores da região 8, incluindo quem não tem nenhuma | `LEFT JOIN` |
| 24 | Inscrições das equipes dos treinadores 1 a 3 | `RIGHT JOIN` |
| 25 | Resultados das batalhas concluídas do "Torneio da Liga 02" | `JOIN` em 5 tabelas |
| 26 | Regiões cujos torneios somam mais de 40.000 em premiações | `JOIN` + `HAVING` |
| 27 | Golpes executados ≥ 900 vezes e o dano total | `JOIN` + `HAVING` |
| 28 | Pokémons da "Equipe principal 1" | `JOIN` em 4 tabelas |

### Subconsultas (29–38)

| # | O que responde | Conceitos |
|---|---|---|
| 29 | Golpes mais fortes que Brasas | Subconsulta escalar |
| 30 | Batalhas concluídas acima da duração média | Subconsulta com `AVG` |
| 31 | Golpe(s) físico(s) de menor precisão | Subconsulta com `MIN` |
| 32 | Espécies do tipo Dragão | `IN` aninhado |
| 33 | Golpes nunca usados em batalha | `NOT IN` |
| 34 | Tipos que não têm golpes de STATUS | `NOT IN` com tratamento de `NULL` |
| 35 | Golpes físicos mais fortes que algum golpe especial de Fogo | `> ANY` |
| 36 | Golpes físicos com o mesmo poder de algum golpe especial de Fogo | `IN` |
| 37 | Pokémons com nível maior que todos os do treinador 27 | `> ALL` |
| 38 | Treinadores inscritos no "Torneio da Liga 35" | `IN` aninhado |

### Subconsultas correlacionadas e `EXISTS` (39–46)

| # | O que responde | Conceitos |
|---|---|---|
| 39 | Golpes acima da média de poder do próprio tipo | Subconsulta correlacionada |
| 40 | Batalha mais longa de cada torneio | Correlacionada com `MAX` |
| 41 | Pokémon de menor nível de cada treinador (1 a 5) | Correlacionada com `MIN` |
| 42 | Tipos que têm pelo menos uma espécie lendária | `EXISTS` |
| 43 | Equipes (id ≤ 120) sem nenhuma inscrição | `NOT EXISTS` |
| 44 | Espécies que o treinador 1 tem e o treinador 2 não | `NOT EXISTS` (diferença) |
| 45 | Região(ões) com mais espécies | `HAVING ... >= ALL` |
| 46 | Treinador com mais vitórias (exceto o 1) | `HAVING ... >= ALL` |

### Modificação de dados (47–50)

| # | O que faz | Conceitos |
|---|---|---|
| 47 | Ajusta para 100 a precisão dos golpes de STATUS abaixo de 75 | `UPDATE`, conferência antes/depois |
| 48 | Cria a região Paldea e um treinador nela | `INSERT ... RETURNING`, `INSERT` com subconsulta |
| 49 | Cancela as batalhas agendadas de torneios de 2026 | `UPDATE` com `IN` |
| 50 | Remove equipes de treinadores sem Pokémon | `DELETE` com `NOT IN`, análise de chave estrangeira |

## Destaques

### Divisão relacional (Lista A, consulta 15)

"Quais treinadores têm Pokémons de **todos** os tipos que aparecem em Kanto?" SQL não tem um operador "para todo", então a pergunta é reescrita como *não existe tipo de Kanto que o treinador não tenha*:

```sql
SELECT t.id_treinador, t.nome
FROM   treinador t
WHERE  NOT EXISTS (
        SELECT 1
        FROM   tipo tp
        WHERE  tp.id_tipo IN (SELECT et.id_tipo
                                FROM especie e
                                JOIN regiao r ON r.id_regiao = e.id_regiao
                                JOIN especie_tipo et ON et.id_especie = e.id_especie
                               WHERE r.nome = 'Kanto')
          AND  NOT EXISTS (
                SELECT 1
                FROM   pokemon p
                JOIN   especie_tipo et2 ON et2.id_especie = p.id_especie
                WHERE  p.id_treinador = t.id_treinador
                  AND  et2.id_tipo    = tp.id_tipo
          )
);
```

### Subtotais com ROLLUP (Lista A, consulta 19)

Uma única consulta devolve a contagem por região e raridade, o subtotal de cada região e o total geral. `GROUPING()` indica quais linhas são de resumo:

```sql
SELECT   r.nome AS regiao,
         e.raridade,
         GROUPING(r.nome)     AS resumo_regiao,
         GROUPING(e.raridade) AS resumo_raridade,
         COUNT(p.id_pokemon)  AS quantidade
FROM     pokemon p
JOIN     treinador t ON t.id_treinador = p.id_treinador
JOIN     regiao r    ON r.id_regiao    = t.id_regiao
JOIN     especie e   ON e.id_especie   = p.id_especie
GROUP BY ROLLUP (r.nome, e.raridade)
ORDER BY r.nome, e.raridade;
```

### O maior grupo com `>= ALL` (Lista B, consulta 45)

Para achar a região com mais espécies sem usar `LIMIT`, o grupo é comparado com a contagem de **todos** os outros grupos. Se houver empate, todas as regiões empatadas aparecem:

```sql
SELECT r.nome   AS regiao,
       COUNT(*) AS qtd_especies
FROM especie e
JOIN regiao r ON r.id_regiao = e.id_regiao
GROUP BY r.id_regiao, r.nome
HAVING COUNT(*) >= ALL (SELECT COUNT(*)
                        FROM especie
                        GROUP BY id_regiao);
```

### Integridade referencial no `DELETE` (Lista B, consulta 50)

Antes de apagar, a consulta lista o que seria removido e depois confere o que sobrou. Um ponto que ela mostra: tentar apagar os **treinadores** sem Pokémon falharia, porque eles ainda são referenciados pelas equipes cadastradas no nome deles. Por isso o `DELETE` é feito primeiro na tabela `equipe`.

## Conceitos praticados

- `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, `NATURAL JOIN`, auto-junção e junção no `WHERE`
- Filtros: `BETWEEN`, `AND`/`OR`/`NOT`, intervalos de datas, `DISTINCT`
- Agregação: `COUNT`, `COUNT DISTINCT`, `SUM`, `AVG`, `MAX`, `MIN`, `FILTER`
- `GROUP BY` + `HAVING`
- Subconsultas escalares, correlacionadas, no `FROM` e no `HAVING`
- `IN`, `NOT IN`, `EXISTS`, `NOT EXISTS`, `ANY`, `ALL`
- Divisão relacional
- `UNION`
- `ROLLUP` e `GROUPING`
- Modificação de dados: `INSERT ... RETURNING`, `UPDATE`, `DELETE` e restrições de chave estrangeira

## Autora

**Paula Moschioni** · [GitHub](https://github.com/paulamoschioni)
