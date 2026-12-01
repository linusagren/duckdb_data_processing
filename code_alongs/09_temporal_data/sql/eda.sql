-- 5. plocka ut alla rutter där göteborg är med

-- 1. plocka ut alla tåg som kommer i tid
SELECT train_id, route, platform, passengers
FROM train_schedules
WHERE status = 'On Time';

-- 2. alla tåg som är försenade mer än 60 min
SELECT 
    train_id AS delayed_train_id, 
    route, 
    platform, 
    passengers
FROM train_schedules
WHERE DATE_DIFF('minute', scheduled_arrival, actual_arrival) > 60;

-- 3. alla tåg med passagerare lägre än 150
SELECT
    train_id, 
    route, 
    platform, 
    passengers
FROM train_schedules
WHERE passengers < 150;

-- 4. alla tåg som kommit före sin tid
SELECT
    train_id, 
    route, 
    platform, 
    passengers
FROM train_schedules
WHERE status = 'Early'; --WHERE actual_arrival < scheduled_arrival;