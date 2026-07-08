{{

    config(
        materialized = "incremental",
        on_schema_change = "fail"
    )

}}

WITH src_ratings as(
    select * from {{ ref("src_ratings")}}
)

select
    user_id,
    movie_id,
    rating,
    rating_timestamp
FROM src_ratings
where rating is not null

--code for incrementl , table will automatically updte itself
{% if is_incremental()%}
    and rating_timestamp > (select max(rating_timestamp) from {{this}} )
{% endif %}