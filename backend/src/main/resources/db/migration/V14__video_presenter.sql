-- =====================================================================
-- V14: who demonstrates the exercise in a library video (male / female trainer).
-- A viewing preference only: exercises and workout plans are the same for everyone.
-- NULL = not labelled (existing entries).
-- =====================================================================

ALTER TABLE exercise_videos ADD COLUMN presenter VARCHAR(10);
ALTER TABLE exercise_videos ADD CONSTRAINT ck_ev_presenter CHECK (presenter IN ('MALE', 'FEMALE'));
CREATE INDEX idx_ev_exercise_presenter ON exercise_videos (exercise_id, presenter);
