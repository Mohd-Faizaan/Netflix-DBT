with raw_movies as
(
select * from {{ source('netflix_dbt', 'r_movies') }}
)

select movieID as movie_id,
    title,
    genres

from raw_movies
