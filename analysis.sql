create database callcentreDB;
use callcentreDB;

CREATE TABLE call_center (
    call_id VARCHAR(50) PRIMARY KEY,
    agent VARCHAR(50),
    date DATE,
    time TIME,
    topic VARCHAR(100),
    answered_yn CHAR(1),
    resolved_yn CHAR(1),
    speed_of_answer_sec INT,
    talk_duration VARCHAR(20),
    satisfaction_rating INT,
    talk_duration_seconds INT
);

-- Q1 What is the overall health of the call center?
SELECT 
    COUNT(*) as total_calls,
    SUM(CASE WHEN answered_yn = 'Y' THEN 1 ELSE 0 END) as calls_answered,
    SUM(CASE WHEN answered_yn = 'N' THEN 1 ELSE 0 END) as calls_abandoned,
    ROUND(AVG(satisfaction_rating), 2) as avg_satisfaction_score
FROM call_center;

-- Q2 Who are our top performing agents?
SELECT 
    agent, 
    COUNT(*) as total_handled, 
    ROUND(AVG(satisfaction_rating), 2) as avg_rating,
    ROUND(AVG(talk_duration_seconds), 0) as avg_handle_time_sec
FROM call_center
WHERE answered_yn = 'Y'
GROUP BY agent
ORDER BY avg_rating DESC;

-- Q3 Which topics are causing the most trouble?
SELECT 
    topic, 
    COUNT(*) as volume,
    ROUND(AVG(speed_of_answer_sec), 1) as avg_wait_time,
    ROUND(AVG(satisfaction_rating), 2) as avg_satisfaction
FROM call_center
GROUP BY topic
ORDER BY volume DESC;

-- Q4 Do customers give better ratings when we answer faster?
SELECT 
    CASE 
        WHEN speed_of_answer_sec < 60 THEN 'Fast (<60s)'
        WHEN speed_of_answer_sec BETWEEN 60 AND 120 THEN 'Medium (60-120s)'
        ELSE 'Slow (>120s)'
    END as speed_bucket,
    COUNT(*) as call_count,
    ROUND(AVG(satisfaction_rating), 2) as avg_rating
FROM call_center
WHERE answered_yn = 'Y'
GROUP BY 1
ORDER BY avg_rating DESC;
