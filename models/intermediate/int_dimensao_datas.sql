with datas as (
    select col as dt_data
    from explode(sequence(
        date '2000-01-01',
        date '2035-12-31',
        interval 1 day
    ))
)

, calendario as (
    select
        cast(date_format(dt_data, 'yyyyMMdd') as int) as pk_data
        , dt_data
        , year(dt_data) as ano
        , quarter(dt_data) as trimestre
        , month(dt_data) as mes
        , day(dt_data) as dia
        , dayofweek(dt_data) as dia_semana
        , date_format(dt_data, 'yyyy-MM') as ano_mes
        , case
            when dayofweek(dt_data) in (1, 7) then true
            else false
          end as fim_de_semana
    from datas
)

select * from calendario