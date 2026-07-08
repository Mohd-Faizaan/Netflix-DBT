WITH src_score as(
    select * from {{ ref ("src_genome_score")}}
)

select
    movie_id,
    tag_id,
    ROUND(relevance,4) as relevance_score
FROM src_score
where relevance > 0