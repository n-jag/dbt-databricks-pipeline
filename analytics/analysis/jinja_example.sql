{% set roles = ['data_engineer', 'data_analyst', 'data_scientist'] -%}

{%for role in roles -%}
SELECT 
    serch_term,
    COUNT(*) AS postings
    FROM {{ref('stg_job_postings')}}
    WHERE search_term ='{{role | title}}'
    GROUP BY search_term
    {{ "UNION ALL" if not loop.last }}
{%endfor%}