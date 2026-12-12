# SQL FizzBuzz Challenge (MySQL Sakila Database)

A concise SQL solution to the classic **FizzBuzz** technical interview problem, implemented in MySQL using `CASE WHEN` conditional branching and the `MOD()` modulo operator against the Sakila `category` table (`category_id` 1–16).

---

## Challenge Rules
Given a sequence of numbers (`category_id`):
* Return **`FizzBuzz`** when the number is divisible by **both 3 and 5** (multiples of 15)
* Return **`Fizz`** when the number is divisible by **3**
* Return **`Buzz`** when the number is divisible by **5**
* Return **`None`** for all other numbers

---

## SQL Solution

```sql
SELECT
    category_id,
    CASE
        WHEN MOD(category_id, 3) = 0 AND MOD(category_id, 5) = 0 THEN 'FizzBuzz'
        WHEN MOD(category_id, 3) = 0 THEN 'Fizz'
        WHEN MOD(category_id, 5) = 0 THEN 'Buzz'
        ELSE 'None'
    END AS fizzbuzz_label
FROM category
ORDER BY category_id ASC;
```

### Why Evaluation Order Matters
SQL evaluates `CASE WHEN` branches sequentially from top to bottom and stops at the **first** condition that evaluates to `TRUE`. Checking `MOD(category_id, 3) = 0 AND MOD(category_id, 5) = 0` first ensures multiples of 15 (such as `category_id = 15`) are labeled `'FizzBuzz'` rather than exiting early on the `'Fizz'` (`% 3`) branch.

---

## Sample Output (`category_id` 1–16)

| `category_id` | `fizzbuzz_label` | Rule Triggered |
| :--- | :--- | :--- |
| `1` | `None` | Not divisible by 3 or 5 |
| `2` | `None` | Not divisible by 3 or 5 |
| `3` | `Fizz` | Divisible by 3 |
| `4` | `None` | Not divisible by 3 or 5 |
| `5` | `Buzz` | Divisible by 5 |
| `6` | `Fizz` | Divisible by 3 |
| `9` | `Fizz` | Divisible by 3 |
| `10` | `Buzz` | Divisible by 5 |
| `12` | `Fizz` | Divisible by 3 |
| `15` | `FizzBuzz` | Divisible by both 3 and 5 |
| `16` | `None` | Not divisible by 3 or 5 |

---

## Repository Files
* `sakila_fizzbuzz.sql` — Formatted MySQL query with problem criteria and expected output comments.
