{{
    config (
        materialized = 'ephemeral'
    )
}}

WITH movies as
(
    SELECT * from {{ ref("dim_movies")}}
),
tags as(
    select * from {{ref("dim_genome_tags")}}
),
scores as (
    SELECT * from {{ ref("fct_genome_scores")}}
)

select
    m.movie_id,
    m.movie_title,
    m.genres,
    t.tag_name,
    s.relevance_score

from movies m
LEFT JOIN scores s ON m.movie_id = s.movie_id
LEFT JOIN tags t ON t.tag_id = s.tag_id