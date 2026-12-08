CREATE EXTERNAL TABLE IF NOT EXISTS llm_eval_results (
    conversation_id STRING,
    context STRING,
    prompt STRING,
    response STRING,
    groundedness_score INT,
    sycophancy_detected BOOLEAN,
    rationale STRING,
    evaluated_at STRING
)
ROW FORMAT SERDE 'org.openx.data.jsonserde.JsonSerDe'
LOCATION 's3://your-eval-bucket/scored/';

-- Daily reliability summary
SELECT
    substr(evaluated_at, 1, 10) AS eval_date,
    COUNT(*) AS total_evals,
    ROUND(AVG(groundedness_score), 2) AS avg_groundedness,
    ROUND(100.0 * SUM(CASE WHEN sycophancy_detected THEN 1 ELSE 0 END) / COUNT(*), 2) AS sycophancy_rate_pct
FROM llm_eval_results
GROUP BY 1
ORDER BY 1 DESC;
