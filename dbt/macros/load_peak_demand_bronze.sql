{% macro load_peak_demand_bronze() %}
    {% set statement %}
        merge into {{ source('bronze', 'monthly_peak_demand_raw') }} as target
        using (
            select month, value, partial
            from read_files(
                '/Volumes/kseb_bronze/kseb_schema/kseb/monthly_peak_demand_met_mw.json',
                format => 'json',
                multiLine => true
            )
        ) as incoming
        on target.month = incoming.month
        when matched then update set value = incoming.value, partial = incoming.partial
        when not matched then insert (month, value, partial)
        values (incoming.month, incoming.value, incoming.partial)
    {% endset %}
    {% do run_query(statement) %}
{% endmacro %}
