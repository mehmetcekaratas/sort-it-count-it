create table settings(id int primary key default 1 check(id=1), is_open boolean default true, goal int default 100 check(goal>0), round int default 1);
insert into settings default values;
create table responses(id bigint generated always as identity primary key, parent_name text not null check(length(parent_name) between 3 and 80), student_name text not null check(length(student_name) between 3 and 80), class_name text not null check(length(class_name) between 1 and 20), waste text not null check(waste in ('paper','plastic','glass','metal','other','none')), device uuid not null unique, created_at timestamptz default now());
create table admins(user_id uuid primary key references auth.users on delete cascade);
alter table settings enable row level security;
alter table responses enable row level security;
alter table admins enable row level security;
create function is_admin() returns boolean language sql security definer set search_path=public as $$ select exists(select 1 from admins where user_id=auth.uid()) $$;
create policy a1 on responses for select using (is_admin());
create policy a2 on settings for all using (is_admin()) with check (is_admin());
create function submit_response(p text, s text, c text, w text, d uuid) returns int language plpgsql security definer set search_path=public as $$
declare st settings;
begin
  select * into st from settings where id=1 for share;
  if not st.is_open then raise exception 'CLOSED'; end if;
  insert into responses(parent_name,student_name,class_name,waste,device) values(trim(p),trim(s),trim(c),w,d);
  return st.round;
end $$;
-- public: totals only, never names
create function get_stats() returns json language sql security definer set search_path=public as $$
  select json_build_object('open',is_open,'goal',goal,'round',round,
    'counts',(select coalesce(json_object_agg(waste,n),'{}') from (select waste,count(*) n from responses group by waste) t)) from settings where id=1 $$;
create function reset_survey() returns void language plpgsql security definer set search_path=public as $$
begin
  if not is_admin() then raise exception 'DENIED'; end if;
  delete from responses where true;
  update settings set round=round+1 where id=1;
end $$;
