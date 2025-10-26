{% snapshot snapshot_name %}
    {{
        config(
            target_schema='dev_schema',
            target_database='HDFC_DB',
            unique_key='id',
            strategy='check',
            check_cols=['status']
        )
    }}

    select * from {{ source('s1', 't_ticket_track') }}
 {% endsnapshot %}