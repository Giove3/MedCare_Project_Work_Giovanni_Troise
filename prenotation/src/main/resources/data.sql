INSERT INTO visit (visit_id, code, description, duration_min, price, specialization, flag_deleted)
VALUES
(1, 'CARD', 'Visita cardiologica', 45, 90.00, 'CARD', FALSE),
(2, 'ORTO', 'Visita ortopedica', 45, 85.00, 'ORTO', FALSE),
(3, 'DERM', 'Visita dermatologica', 30, 70.00, 'DERM', FALSE),
(4, 'OCUL', 'Visita oculistica', 40, 80.00, 'OCUL', FALSE),
(5, 'ECO', 'Ecografia', 30, 60.00, 'ECO', FALSE);

INSERT INTO visit_slot (slot_id, doctor_id, visit_id, visit_date, start_time, end_time, available)
VALUES
(1001, 10, 1, DATE '2027-01-20', TIME '09:00:00', TIME '10:00:00', FALSE),
(1002, 10, 1, DATE '2027-01-20', TIME '10:00:00', TIME '11:00:00', TRUE),
(1003, 11, 4, DATE '2027-01-20', TIME '11:00:00', TIME '12:00:00', TRUE),
(1004, 10, 1, DATE '2027-01-21', TIME '09:00:00', TIME '10:00:00', TRUE);

INSERT INTO prenotation (
    prenotation_id, user_id, doctor_id, visit_type_id, slot_id, date, slot_time,
    status, created_at, fl_deleted, deleted_at
)
VALUES
(2001, 100, 10, 1, 1001, DATE '2027-01-20', TIME '09:00:00', 'ACTIVE', TIMESTAMP '2027-01-13 10:00:00', FALSE, NULL);

ALTER TABLE visit ALTER COLUMN visit_id RESTART WITH 6;
ALTER TABLE visit_slot ALTER COLUMN slot_id RESTART WITH 1005;
ALTER TABLE prenotation ALTER COLUMN prenotation_id RESTART WITH 2002;