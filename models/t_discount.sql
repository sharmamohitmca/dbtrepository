select price,n_name
from {{ source('s1', 't_customers') }}