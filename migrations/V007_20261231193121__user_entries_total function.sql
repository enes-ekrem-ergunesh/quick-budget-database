-- user_entries_total function
-- calculate total amount of user entries filtered by type, category, date range

create function user_entries_total(user_id uuid, entry_type entry_type, category_id uuid DEFAULT NULL::uuid, start_date date DEFAULT NULL::date, end_date date DEFAULT NULL::date) returns double precision
    stable
    language sql
as
$$select coalesce(sum(e.amount), 0)
 from entry e
 where e.user_id = $1
   and e.status = 'completed'
   and e.type = $2
   and case
           when $3 is not null then e.category_id = $3
           else true end
   and case when $4 is not null then e.entry_date between $4 and $5 else true end
    ;$$;

alter function user_entries_total(uuid, entry_type, uuid, date, date) owner to qbudget;

