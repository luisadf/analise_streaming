🧱 Modelagem de Dados

O banco foi projetado de forma normalizada para simular dados reais de plataformas de streaming.

Entidades principais:

users → informações dos usuários

videos → catálogo de filmes e séries

devices → tipos de dispositivos utilizados

sessions → sessões de visualização (tabela fato)

Principais relacionamentos:

1 usuário → várias sessões

1 vídeo → várias sessões

1 dispositivo → várias sessões

📊 KPIs e Métricas Analisadas

A análise explora principais métricas do negócio, como:

Uso da plataforma

Total de sessões

Tempo total assistido

Média de tempo por sessão

Comportamento do usuário

Países com mais usuários

Plano mais usado (Free vs Premium)

Faixa etária média

Conteúdo

Gênero mais assistido

Línguas mais consumidas

Vídeos com melhor rating

Conteúdos com maior engajamento (eventos/interações)

Tecnologia

Dispositivo mais utilizado (TV, Mobile, PC, Tablet)

Qualidade de playback vs tempo assistido

🔍 Principais Consultas SQL

As consultas completas estão no arquivo analysis_queries.sql, mas incluem análises como:

Top 5 usuários mais ativos

Ranking de vídeos com maior engajamento

Média de tempo assistido por dispositivo

País + gênero mais assistido

Relação entre qualidade e duração da sessão

🚀 Tecnologias Utilizadas

MySQL Workbench

MySQL Server

SQL (joins, agregações, subconsultas)

Git & GitHub

Modelagem Relacional

🎯 Objetivo do Projeto

Este projeto foi construído para demonstrar:

pensamentos analíticos

organização profissional

boas práticas de SQL

criação de dashboards ou insights

capacidade de simular dados de um negócio real
