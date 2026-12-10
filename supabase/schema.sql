-- Receivables tracker: database setup.
-- Run this ONCE in Supabase: SQL Editor > New query > paste everything > Run.

-- ---------- Tables ----------
create table if not exists execs (
  id text primary key,
  name text not null,
  phone text, email text, region text,
  created_by text, created_at timestamptz default now(),
  updated_by text, updated_at timestamptz default now()
);

create table if not exists customers (
  id text primary key,
  code text,
  name text not null,
  contact text, phone text, email text, city text,
  credit_days integer default 30,
  exec_id text references execs(id) on delete set null,
  status text default 'Active',
  created_by text, created_at timestamptz default now(),
  updated_by text, updated_at timestamptz default now()
);
create unique index if not exists customers_name_uq on customers (lower(name));

create table if not exists invoices (
  id text primary key,
  date date,
  no text not null,
  comm text, pi text,
  cust_id text not null references customers(id) on delete restrict,
  qty numeric,
  value numeric(14,2) not null,
  remarks text,
  created_by text, created_at timestamptz default now(),
  updated_by text, updated_at timestamptz default now()
);
create unique index if not exists invoices_no_uq on invoices (lower(no));

create table if not exists payments (
  id text primary key,
  date date,
  inv_id text not null references invoices(id) on delete restrict,
  amount numeric(14,2) not null check (amount > 0),
  method text, ref text, remarks text,
  created_by text, created_at timestamptz default now(),
  updated_by text, updated_at timestamptz default now()
);

-- ---------- Security: only signed-in staff can read or write ----------
alter table execs enable row level security;
alter table customers enable row level security;
alter table invoices enable row level security;
alter table payments enable row level security;

drop policy if exists "staff full access" on execs;
drop policy if exists "staff full access" on customers;
drop policy if exists "staff full access" on invoices;
drop policy if exists "staff full access" on payments;
create policy "staff full access" on execs     for all to authenticated using (true) with check (true);
create policy "staff full access" on customers for all to authenticated using (true) with check (true);
create policy "staff full access" on invoices  for all to authenticated using (true) with check (true);
create policy "staff full access" on payments  for all to authenticated using (true) with check (true);

grant select, insert, update, delete on execs, customers, invoices, payments to authenticated;

-- ---------- Live updates on every computer ----------
alter publication supabase_realtime add table execs, customers, invoices, payments;

-- ---------- Your existing data (from the ALEX, VERTICLE and SOLOTEX files) ----------
insert into execs (id, name) values ('e_priyantha', 'Priyantha') on conflict (id) do nothing;

insert into customers (id, code, name, credit_days, exec_id, status) values
 ('c_alex',     'CUST-001', 'Alex Apparels',      30, 'e_priyantha', 'Active'),
 ('c_vertical', 'CUST-002', 'Vertical Jeans Co.', 30, null,          'Active'),
 ('c_solotex',  'CUST-003', 'Solotex',            30, 'e_priyantha', 'Active')
on conflict (id) do nothing;

insert into invoices (id, date, no, comm, pi, cust_id, qty, value, remarks) values
 ('i01','2024-02-15','NAE24-020','NAE/ALEX APPARELS/24/12',null,'c_alex',50050,4379.38,null),
 ('i02','2024-02-28','NAE24-025','NAE/ALEX APPARELS/24/12',null,'c_alex',99950,8745.63,'Source value 8,745.625'),
 ('i03','2025-01-26','NAE25-0018','NAE24-300',null,'c_alex',20000,2200,null),
 ('i04','2025-01-30','NAE25-0021','NAE25-296',null,'c_alex',20000,2200,null),
 ('i05','2025-01-31','NAE25-0037','NAE25-318',null,'c_alex',20000,2200,null),
 ('i06','2025-05-03','NAE25-0139','NAE25-423',null,'c_alex',10000,600,null),
 ('i07','2025-05-03','NAE25-0139-B','NAE25-423',null,'c_alex',10000,600,'Duplicate inv no. in source file - please confirm'),
 ('i08','2025-09-15','NAE25-0435','NAE25-599',null,'c_alex',38000,2850,null),
 ('i09','2025-05-26','NAE25-0181','NAE25-443','NAE/VERTICAL/25/368','c_vertical',7000,945,null),
 ('i10','2025-05-31','NAE25-0230','NAE25-464','NAE/VERTICAL/25/368','c_vertical',15000,2025,null),
 ('i11','2025-05-31','NAE25-0235','NAE25-485','NAE/VERTICAL/25/368','c_vertical',8000,1080,null),
 ('i12','2025-05-31','NAE25-0235B','NAE25-492','NAE/VERTICAL/25/368','c_vertical',12000,1620,null),
 ('i13','2025-08-02','NAE25-0382','NAE25-542','NAE/VERTICAL/25/471','c_vertical',3000,405,null),
 ('i14','2025-10-12','NAE25-0482','NAE25-642','NAE/VERTICAL/25/581','c_vertical',8205,820.5,null),
 ('i15','2025-10-20','NAE25-0501','NAE25-661','NAE/VERTICAL/25/604','c_vertical',3258,130.32,null),
 ('i16','2025-10-22','NAE25-0505','NAE25-661','NAE/VERTICAL/25/604','c_vertical',1305,52.2,null),
 ('i17','2025-10-22','NAE25-0506','NAE25-661','NAE/VERTICAL/25/604','c_vertical',1818,72.72,null),
 ('i18','2025-10-23','NAE25-0521','NAE25-661','NAE/VERTICAL/25/604','c_vertical',3469,138.76,null),
 ('i19','2025-08-31','NAE25-0418','NAE25-593',null,'c_solotex',3927.165,94.25,'DEPOSITED 150'),
 ('i20','2025-09-25','NAE25-0456','NAE25-616',null,'c_solotex',109361.33,2624.67,'PAID 7200 OF WHICH 490 IS DAMAGED NOTE RETURNED BY BANK, PRICE IN YARD'),
 ('i21','2025-09-30','NAE25-0459','NAE25-616',null,'c_solotex',218722.66,5249.34,null),
 ('i22','2025-10-23','NAE25-0520','NAE25-658',null,'c_solotex',232000,5568,null)
on conflict (id) do nothing;

insert into payments (id, date, inv_id, amount, method) values
 ('p01','2024-04-01','i01',4379.38,'Fund Transfer'),
 ('p02','2024-04-29','i02',8745.63,'Fund Transfer'),
 ('p03','2025-03-06','i03',2200,'Fund Transfer'),
 ('p04','2025-03-06','i04',2200,'Fund Transfer'),
 ('p05','2025-03-06','i05',2200,'Fund Transfer'),
 ('p06','2025-06-22','i06',600,'Fund Transfer'),
 ('p07','2025-06-22','i07',451.68,'Fund Transfer'),
 ('p08','2025-11-10','i09',945,'Cash'),
 ('p09','2025-11-10','i10',2025,'Cash'),
 ('p10','2025-11-10','i11',1080,'Cash'),
 ('p11','2025-11-10','i12',1620,'Cash'),
 ('p12','2025-11-10','i13',405,'Cash'),
 ('p13','2025-09-28','i19',94.25,'Cash'),
 ('p14','2025-10-13','i20',2624.67,'Cash'),
 ('p15','2025-10-13','i21',5249.34,'Cash')
on conflict (id) do nothing;
