# 🎬 IMDb Top 250 — Análise Cinematográfica e Financeira (SQL + Power BI)

Dashboard interativo desenvolvido com **SQL Server** e **Power BI** para explorar os 250 filmes mais bem avaliados da história segundo o IMDb. O projeto vai além de um ranking estático, combinando uma visão panorâmica da indústria por década e gênero com uma ficha técnica individual interativa para cada título.

---

## 📊 Visão Geral do Dashboard

### 1. Panorama Geral (Visão Executiva)
Análise agregada da lista completa com filtros por década e classificação indicativa:
- **KPIs Principais:** ROI médio (1,9x), Nota Média IMDb (8,3), Bilheteria Total (\$59,68 Bi) e Orçamento Médio (\$134,21 Mi).
- **Distribuição:** Volume de filmes por gênero, classificação indicativa (MPAA), mapa de países de origem e ranking Top 10 por nota do público.

![Visão Geral do Dashboard](visao_geral.jpg)

### 2. Ficha Técnica por Filme (Detalhamento Individual)
Raio-X dinâmico ao selecionar qualquer título da lista (ex.: *12 Years a Slave*):
- **Métricas do Título:** ROI individual, Nota IMDb, Metascore (crítica), Bilheteria e Orçamento.
- **Informações e Premiações:** Pôster dinâmico, sinopse, gêneros, país de origem e um bloco condicional em DAX que exibe a estatueta dourada e o total de Oscars conquistados apenas quando o filme possui vitórias registradas.

![Ficha Técnica por Filme](ficha_filme.jpg)

---

## 🛠️ Arquitetura e Etapas Técnicas

### 1. Modelagem e Tratamento de Dados (SQL)
Toda a camada de preparação foi estruturada no banco antes da ingestão no Power BI:
- **`criando a tabela oscars.sql`:** Criação e população da tabela `oscar_vitorias` com o histórico de estatuetas conquistadas pelos filmes da lista.
- **`Projeto-Imdb.sql`:**
  - Tratamento de valores nulos com `COALESCE` e padronização de campos na view principal (`vw_filme`).
  - Cruzamento relacional via `JOIN` na view `vw_filmes_oscar` para integrar os dados de premiação ao catálogo principal.

### 2. Modelagem Analítica e DAX (Power BI)
- **Relacionamentos:** Integração entre as views e tabelas auxiliares de gêneros e países no modelo estrela.
- **Medidas Dinâmicas:**
  - Cálculo de retorno sobre investimento (`ROI`) considerando apenas títulos com orçamento e bilheteria válidos.
  - Exibição condicional de imagem (`Estatueta URL`) categorizada como *URL da imagem* para renderizar a estatueta somente em filmes premiados.
  - Contagem dinâmica (`Qtd Oscars Texto`) alternando entre o número de estatuetas e `"Sem Oscar"`.

---

## 📌 Premissas e Limitações dos Dados
- **Premiações no Oscar:** Contagem compilada manualmente considerando exclusivamente **estatuetas competitivas vencidas** (não contabiliza indicações ou prêmios honorários).
- **Cálculo de ROI:** Calculado apenas sobre os registros da base original que possuem ambos os valores (orçamento e bilheteria) preenchidos.
- **Gêneros:** Um mesmo filme pode pertencer a múltiplas categorias simultaneamente, refletindo na contagem agregada do gráfico de barras.
- **Empates no Top 10:** Filmes com a mesma avaliação média do público são ordenados conforme o critério de desempate da base original.

---

## 📂 Estrutura do Repositório

```text
├── Projeto IMDB.pbix              # Arquivo completo do dashboard no Power BI
├── criando a tabela oscars.sql    # Script DDL/DML da tabela de vitórias no Oscar
├── Projeto-Imdb.sql               # Script de criação das views tratadas
├── estatueta oscar arrumada.png   # Ativo visual utilizado na medida dinâmica
├── visao_geral.jpg                # Captura de tela da página 1
├── ficha_filme.jpg                # Captura de tela da página 2
└── README.md                      # Documentação do projeto
