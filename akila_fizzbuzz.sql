-- ============================================================================
-- SQL FizzBuzz Challenge (MySQL Sakila Database)
-- ============================================================================
-- Problem Statement:
-- Evaluate a sequence of integers (category_id 1 through 16 in Sakila):
--   * Return 'FizzBuzz' if divisible by both 3 and 5
--   * Return 'Fizz'     if divisible by 3
--   * Return 'Buzz'     if divisible by 5
--   * Return 'None'     otherwise
-- ============================================================================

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

-- Expected Output (Sakila category_id 1–16):
-- category_id | fizzbuzz_label
-- 1           | None
-- 2           | None
-- 3           | Fizz
-- 4           | None
-- 5           | Buzz
-- 6           | Fizz
-- 7           | None
-- 8           | None
-- 9           | Fizz
-- 10          | Buzz
-- 11          | None
-- 12          | Fizz
-- 13          | None
-- 14          | None
-- 15          | FizzBuzz
-- 16          | None
