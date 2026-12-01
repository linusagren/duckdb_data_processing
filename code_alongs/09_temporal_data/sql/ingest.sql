CREATE TABLE IF NOT EXISTS train_schedules AS (
    SELECT
        *
    FROM
        read_csv_auto('data/train_schedules.csv')
);