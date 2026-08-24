# UN Population SQL Project

A PostgreSQL-based SQL project for analyzing United Nations population data using SQL queries.

## 1. Project Structure

```text
un-population-sql/
├── data/
├── queries/
├── create_un_population_db.sql
├── create_table_un_population.sql
├── .gitignore
└── README.md
```

## 2. Requirements

* PostgreSQL
* `psql` command-line client
* UN Population database and required tables
* Git

Check PostgreSQL installation:

```bash
psql --version
```

Check Git installation:

```bash
git --version
```

## 3. Clone the Project

Clone the project repository:

```bash
git clone  https://gitlab.com/mountblue/38_3/rahul/sql-un_population-proect.git
```

Move into the project directory:

```bash
cd un-population-sql
```

Check the project files:

```bash
ls
```

## 4. Database Creation

### Local PostgreSQL

This project was developed and tested with PostgreSQL running on the local computer, so `localhost` is used.

Create the database:

```bash
psql -U <POSTGRES_USER> -h localhost -f create_un_population_db.sql
```

Or create the database directly:

```bash
createdb -U <POSTGRES_USER> -h localhost un_population
```

## 5. Local `localhost` Setup

Connect to the local UN Population database:

```bash
psql -U <POSTGRES_USER> -d un_population -h localhost
```

Create the required table:

```bash
psql -U <POSTGRES_USER> -d un_population -h localhost -f create_table_un_population.sql
```

## 6. Remote Server IP / Hostname Setup

For a PostgreSQL database hosted on another machine:

```bash
psql -U <POSTGRES_USER> -d un_population -h <SERVER_IP_OR_HOSTNAME>
```

Example:

```bash
psql -U <POSTGRES_USER> -d un_population -h db.example.com
```

For a remote database setup, replace `localhost` with the appropriate server IP address or hostname.

## 7. Connecting to the Database

Connect using:

```bash
psql -U <POSTGRES_USER> -d un_population -h localhost
```

Inside PostgreSQL, check the available tables:

```sql
\dt
```

Check the structure of the population table:

```sql
\d un_population
```

Exit PostgreSQL:

```sql
\q
```

## 8. Running SQL Query Files

From the project root:

```bash
psql -U <POSTGRES_USER> -d un_population -h localhost -f queries/<filename>.sql
```

Example:

```bash
psql -U <POSTGRES_USER> -d un_population -h localhost -f queries/india_population_over_years.sql
```

Another example:

```bash
psql -U <POSTGRES_USER> -d un_population -h localhost -f queries/population_of_asean.sql
```

If you are already inside the `queries` directory:

```bash
psql -U <POSTGRES_USER> -d un_population -h localhost -f <filename>.sql
```

## 9. Basic Password Troubleshooting

When PostgreSQL asks:

```text
Password for user <POSTGRES_USER>:
```

Enter your PostgreSQL user password.

If authentication fails, verify the username and password.

To reset the PostgreSQL user password:

```bash
sudo -u postgres psql
```

Then:

```sql
ALTER USER <POSTGRES_USER> WITH PASSWORD 'your_password';
```

## 10. Short Project Workflow

```bash
git clone <GITHUB_REPOSITORY_URL>

cd un-population-sql

psql -U <POSTGRES_USER> -d un_population -h localhost

psql -U <POSTGRES_USER> -d un_population -h localhost -f queries/<filename>.sql
```

For a remote PostgreSQL server, replace `localhost` with `<SERVER_IP_OR_HOSTNAME>`.
