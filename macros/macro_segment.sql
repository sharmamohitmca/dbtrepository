{% macro macro_segment(column_name ) %}
    case when {{column_name}} in ('BUILDING','HOUSEHOLD','FURNITURE') then 'House_Segement'
     when {{column_name}} in ('MACHINERY','AUTOMOBILE') then 'Auto_Segement'
     else 'others'
    end
{% endmacro %}