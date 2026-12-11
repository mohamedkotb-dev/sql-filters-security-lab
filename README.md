# 🔎 SQL Filtering for Security Investigations (AND, OR, NOT, LIKE)

![Skill](https://img.shields.io/badge/Skill-SQL%20Filtering-blue)
![DB](https://img.shields.io/badge/Database-MariaDB-orange)
![Operators](https://img.shields.io/badge/Operators-AND%20%7C%20OR%20%7C%20NOT%20%7C%20LIKE-black)
![Type](https://img.shields.io/badge/Type-Hands--on%20Lab-lightgrey)

> A hands-on lab from the Google Cybersecurity Certificate (Course 4: *Tools of the Trade: Linux and SQL*). I used SQL filters to pull exactly the records a security team needs from a company database, instead of scrolling through hundreds of rows.

---

## 📖 The Story

A security team has two things on its plate: **suspicious login activity** and **a round of computer updates** across departments.

The database holds hundreds of rows in two tables, `log_in_attempts` and `employees`. Reading them by hand isn't an option. The only way to answer "what happened?" and "who needs the update?" is to **filter precisely**.

My job as the analyst: write six queries, each one narrowing the data down to the records that matter.

---

## 🧪 The Six Investigations

### 🕵️ Part 1: Suspicious login activity (`log_in_attempts`)

| # | Question | Query logic | Result |
|---|----------|-------------|--------|
| 1 | Which logins **failed after business hours**? | `login_time > '18:00' AND success = 0` | **19** attempts |
| 2 | What happened around the **suspicious event on 2022-05-09**? | `login_date = '2022-05-09' OR login_date = '2022-05-08'` | **75** attempts |
| 3 | Which logins came from **outside Mexico**? | `NOT country LIKE 'MEX%'` | **144** attempts |

Why these matter: failed logins at odd hours can point to **brute-force attempts**, a narrow date window helps build an **incident timeline**, and logins from unexpected countries are a classic **geographic anomaly**.

### 💻 Part 2: Targeting employee machines (`employees`)

| # | Question | Query logic | Result |
|---|----------|-------------|--------|
| 4 | **Marketing** staff in the **East building** | `department = 'Marketing' AND office LIKE 'East%'` | First user: `elarson` |
| 5 | Everyone in **Finance or Sales** | `department = 'Finance' OR department = 'Sales'` | First Sales user: `lrodriqu` |
| 6 | Everyone **except IT** (already updated) | `NOT department = 'Information Technology'` | **161** employees |

Why these matter: knowing exactly which machines belong to which team is the base of **asset management and patching**.

📸 Screenshot of Task 6 in the MariaDB shell: [`screenshots/task6-not-it-department.png`](./screenshots/task6-not-it-department.png)

All queries are in [`queries.sql`](./queries.sql).

---

## 🛠️ Example

```sql
-- Failed logins after business hours
SELECT *
FROM log_in_attempts
WHERE login_time > '18:00' AND success = 0;
```

---

## 🧠 What I Learned

- **`AND` narrows, `OR` widens, `NOT` excludes.** Combining them gives precise results.
- **`LIKE` with `%`** matches patterns. `'MEX%'` caught both `MEX` and `MEXICO` in one condition.
- **Booleans aren't strings.** `TRUE`/`FALSE` are stored as `1`/`0` and go without quotes.
- **`OR` on the same column needs the column written twice**: `department = 'Finance' OR department = 'Sales'`.
- **Filtering is a security skill.** The same few operators turn raw logs into leads for an investigation.

---

## 🎯 Skills Demonstrated

`SQL` `MariaDB` `WHERE` `AND` `OR` `NOT` `LIKE` `Log analysis` `Data filtering` `Security investigation basics`

---

## 👤 Author

**Mohamed Kotb**: aspiring IT Support / Cybersecurity professional
🔗 [LinkedIn](https://www.linkedin.com/in/mohamed-kotb-a13607444) · 💻 [GitHub](https://github.com/mohamedkotb-dev)

*Completed as part of the Google Cybersecurity Certificate (Coursera). The database and data in this lab are a training scenario.*
