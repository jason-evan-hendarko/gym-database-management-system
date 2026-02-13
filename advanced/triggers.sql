--Fungsi "trigger"
CREATE OR REPLACE TRIGGER trg_schedule_default_status
BEFORE INSERT ON schedule
FOR EACH ROW
BEGIN
  IF :NEW.status IS NULL THEN
    :NEW.status := 'scheduled';
  END IF;
END;
/

-- Tidak isi status → otomatis jadi 'scheduled'
INSERT INTO schedule (
  sched_id, "session", time_start, time_end,
  TRAINER_trainer_id, MEMBER_member_id
) VALUES (
  'SCH931', 'Evening PT',
  TO_TIMESTAMP('2025-07-09 17:00:00', 'YYYY-MM-DD HH24:MI:SS'),
  TO_TIMESTAMP('2025-07-09 18:00:00', 'YYYY-MM-DD HH24:MI:SS'),
  'TR001', 'MB003'
);

SELECT sched_id, "session", time_start, time_end, status FROM schedule
WHERE sched_id = 'SCH931';