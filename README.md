# sql-course-registration

Universitetin qeydiyyat ofisi tələbələrin kurslara yazılmasını bir böyük cədvəldə saxlayırdı. Biz həmin cədvəli addım-addım normallaşdırdıq (1NF, 2NF, 3NF), PostgreSQL-də 7 cədvəllik baza qurduq, nümunə məlumat daxil etdik və ofisin hər gün lazım olan sorğularını yazdıq.

**Fənn:** Python ilə data mühəndisliyi  
**Qrup:** M656as  
**DBMS:** PostgreSQL 16

**Qrup üzvləri:** Mədətzadə İbrahim, Əli Hacızadə, Riad Qurbanov

![ER diaqramı](er_diagram.png)

## Fayllar

| Fayl | Nə var |
|---|---|
| `normalization.pdf` | Hissə 1: anomaliyalar, 1NF, 2NF, 3NF |
| `er_diagram.png` | Hissə 2: son dizaynın ER diaqramı |
| `er_diagram.dbml` | ER diaqramının mənbəyi, dbdiagram.io-da açılır |
| `schema.sql` | Hissə 3: cədvəllər, açarlar və məhdudiyyətlər |
| `data.sql` | Hissə 4: nümunə məlumatlar |
| `queries.sql` | Hissə 5: Q1–Q12 sorğuları |
| `demo.sql` | Təqdimat üçün canlı demo: məhdudiyyətlər və anomaliyaların yoxluğu |
| `docker-compose.yml` | Bazanı Docker-də bir əmrlə qaldırmaq üçün |
| `.github/workflows/sql-check.yml` | Hər push-dan sonra SQL fayllarını boş bazada yoxlayır |

## Necə işlətmək

Faylları bu ardıcıllıqla işlədin:

**schema.sql → data.sql → queries.sql**

### psql ilə

```bash
createdb -U postgres kurs_qeydiyyati
psql -U postgres -d kurs_qeydiyyati -f schema.sql
psql -U postgres -d kurs_qeydiyyati -f data.sql
psql -U postgres -d kurs_qeydiyyati -f queries.sql
```

### pgAdmin və ya DataGrip ilə

Boş baza yaradın, sonra üç faylı eyni ardıcıllıqla Query Tool / console-da açıb işlədin.

### Docker ilə

```bash
docker compose up -d --wait
docker compose exec db psql -U postgres -d kurs_qeydiyyati -f /sql/queries.sql
```

Konteyner ilk dəfə başlayanda `schema.sql` və `data.sql`-i özü işlədir, `--wait` isə baza tam hazır olana qədər gözləyir. Bazanı sıfırdan qurmaq üçün:

```bash
docker compose down -v
docker compose up -d --wait
```

DataGrip-dən qoşulmaq üçün: host `localhost`, port `5432`, baza `kurs_qeydiyyati`, istifadəçi `postgres`, şifrə `postgres`.
5432 portu artıq məşğuldursa, başqa port verin: `DB_PORT=5433 docker compose up -d` (PowerShell-də: `$env:DB_PORT=5433; docker compose up -d`).

`demo.sql`-i baza qalxandan sonra DataGrip-də əmr-əmr işlədin. 2-ci hissədəki əmrlər qəsdən xəta verir: baza səhv məlumatı qəbul etmir.

## Qeydlər

- `schema.sql` `DROP TABLE IF EXISTS` ilə başlayır, onu istədiyiniz qədər təkrar işlədə bilərsiniz.
- `data.sql` əvvəlcə cədvəlləri `TRUNCATE` edir, ona görə ikinci dəfə işlədəndə təkrar açar xətası vermir.
- Q11 (UPDATE) və Q12 (DELETE) məlumatı dəyişir. Əvvəlki vəziyyətə qayıtmaq üçün `schema.sql` və `data.sql`-i yenidən işlədin.
- Hər SQL faylı `SET client_encoding = 'UTF8';` ilə başlayır ki, Windows-da psql «ə», «ı», «ş» kimi hərfləri düzgün oxusun.
- Bütün adlar, e-poçtlar və telefon nömrələri uydurmadır.
