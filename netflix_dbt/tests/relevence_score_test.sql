-- SELECT
--    movie_id,
--    tag_id,
--    relevance_score
-- FROM {{ ref('fct_genome_scores') }}
-- WHERE relevance_score <= 0
-- instead of writing the above code we can use the macro as it is like a function
{{ no_nulls_in_columns(ref('fct_genome_scores'))}}
