INSERT INTO mdt_role (role_id, role_type, role_description)
VALUES
(1, 'ADMIN', 'Amministratore di sistema'),
(2, 'MEDICO', 'Medico'),
(3, 'PAZIENTE', 'Paziente');

INSERT INTO users (
    user_id, nome, cognome, citta, indirizzo, codice_fiscale, telefono,
    username, email, password, role_id, type_doctor, is_internal, is_med, flag_deleted
)
VALUES
(1, 'Admin', 'MedCare', 'Napoli', 'Via Roma 1', 'ADM1234567890', '0810000000',
 'ADM1001', 'admin@medcare.local', '$2y$10$lnvN/WBnX9mCbC1CTYXiSe47xXQe6Nx/3mWx39X2nw/u4kazal8/O', 1, NULL, TRUE, FALSE, 0),

(10, 'Luca', 'Rossi', 'Napoli', 'Via Cardio 10', 'MED1234567890', '0810000010',
 'MED1001', 'l.rossi@medcare.local', '$2y$10$lnvN/WBnX9mCbC1CTYXiSe47xXQe6Nx/3mWx39X2nw/u4kazal8/O', 2, 'CARD', FALSE, TRUE, 0),

(11, 'Giulia', 'Bianchi', 'Napoli', 'Via Oculistica 7', 'MED2234567890', '0810000011',
 'MED1002', 'g.bianchi@medcare.local', '$2y$10$lnvN/WBnX9mCbC1CTYXiSe47xXQe6Nx/3mWx39X2nw/u4kazal8/O', 2, 'OCUL', FALSE, TRUE, 0),

(100, 'Marco', 'Esposito', 'Napoli', 'Via Paziente 3', 'PAT1234567890', '0810000100',
 'PAT1001', 'marco.esposito@medcare.local', '$2y$10$lnvN/WBnX9mCbC1CTYXiSe47xXQe6Nx/3mWx39X2nw/u4kazal8/O', 3, NULL, FALSE, FALSE, 0);

ALTER TABLE mdt_role ALTER COLUMN role_id RESTART WITH 4;
ALTER TABLE users ALTER COLUMN user_id RESTART WITH 101;