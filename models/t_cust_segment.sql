select  distinct c_mktsegment,
        c_name,n_name,
        {{macro_segment("c_mktsegment")}}
from {{ source('s1', 't_customers') }} 
inner join {{ source('s1', 't_nations') }} on n_nationkey = c_nationkey;
