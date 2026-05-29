with users_parsed as (

select 
u.user_id,
case when length(split_part(split_part(replace(replace(trim(u.signup_datetime),'.','-'),'/','-'),' ',1),'-',3))=4 
     then to_date(split_part(replace(replace(trim(u.signup_datetime),'.','-'),'/','-'),' ',1),'DD-MM-YYYY')
when length(split_part(split_part(replace(replace(trim(u.signup_datetime),'.','-'),'/','-'),' ',1),'-',3))=2 
     then to_date(split_part(replace(replace(trim(u.signup_datetime),'.','-'),'/','-'),' ',1),'DD-MM-YY') 
     end as signup_ts,
u.promo_signup_flag
from cohort_users_raw u

),

events_parsed as (

select 
e.user_id,
case when length(split_part(split_part(replace(replace(trim(e.event_datetime),'.','-'),'/','-'),' ',1),'-',3))=4 
     then to_date(split_part(replace(replace(trim(e.event_datetime),'.','-'),'/','-'),' ',1),'DD-MM-YYYY')
when length(split_part(split_part(replace(replace(trim(e.event_datetime),'.','-'),'/','-'),' ',1),'-',3))=2 
     then to_date(split_part(replace(replace(trim(e.event_datetime),'.','-'),'/','-'),' ',1),'DD-MM-YY') 
     end as event_ts,
e.event_type,
e.revenue
from cohort_events_raw e

),

cohort_base as (

select 
u.user_id,
u.promo_signup_flag,
date_trunc('month',u.signup_ts)::date as cohort_month,
date_trunc('month',e.event_ts)::date as activity_month,
extract(month from age(date_trunc('month',e.event_ts),date_trunc('month',u.signup_ts)))::int as month_offset
from users_parsed u
join events_parsed e on u.user_id=e.user_id
where u.signup_ts is not null 
      and e.event_ts is not null 
      and e.event_type is not null 
      and e.event_type!='test_event'
      
)

select 
promo_signup_flag,
cohort_month,
month_offset,
count(distinct user_id) as users_total
from cohort_base
where activity_month between date '2025-01-01' and date '2025-06-01'
group by 
promo_signup_flag,
cohort_month,
month_offset
order by 
promo_signup_flag,
cohort_month,
month_offset;