{{
    config(
        pre_hook=["insert into HDFC_DB.dev_schema.t_audit values('t_cust_segment',current_timestamp(),'Started')"],
        post_hook=["insert into HDFC_DB.dev_schema.t_audit values('t_cust_segment',current_timestamp(),'Completed')"]
    )
}}
select  c_mktsegment,
        c_name,n_name,
        {{macro_segment("c_mktsegment")}} as new_segment
from {{ source('s1', 't_customers') }} 
inner join {{ source('s1', 't_nations') }} on n_nationkey = c_nationkey
