create table parcelas (
  numero int primary key check (numero between 1 and 400),
  valor numeric(10,2) not null check (valor > 0),
  quem text not null default '',
  data date not null default current_date,
  e2e text unique
);
alter table parcelas enable row level security;
-- TROQUE pelos e-mails de vocês
create policy "so o casal" on parcelas for all to authenticated
using (auth.jwt()->>'email' in ('joaovccdlular@gmail.com','maria87025912@gmail.com'))
with check (auth.jwt()->>'email' in ('joaovccdlular@gmail.com','maria87025912@gmail.com'));
