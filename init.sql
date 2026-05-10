CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    last_name VARCHAR(50) NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    middle_name VARCHAR(50),
    address TEXT,
    phone VARCHAR(20) CHECK (phone ~ '^\+?[0-9\-() ]+$'),
    course INTEGER NOT NULL CHECK (course BETWEEN 1 AND 4),
    faculty VARCHAR(100) NOT NULL CHECK (faculty IN ('аграрного менеджменту', 'економіки', 'інформаційних технологій')),
    student_group VARCHAR(20) NOT NULL,
    is_leader BOOLEAN DEFAULT FALSE
);

CREATE TABLE subjects (
    subject_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    hours_per_semester INTEGER NOT NULL,
    semesters_count INTEGER NOT NULL
);

CREATE TABLE exam_results (
    exam_id SERIAL PRIMARY KEY,
    exam_date DATE DEFAULT CURRENT_DATE,
    student_id INTEGER REFERENCES students(student_id) ON DELETE CASCADE,
    subject_id INTEGER REFERENCES subjects(subject_id) ON DELETE CASCADE,
    grade INTEGER NOT NULL CHECK (grade BETWEEN 2 AND 5)
);

INSERT INTO subjects (name, hours_per_semester, semesters_count) VALUES
('Програмування Python', 45, 1),
('Вища математика', 72, 2),
('Бази даних', 60, 1);

INSERT INTO students (last_name, first_name, middle_name, address, phone, course, faculty, student_group, is_leader) VALUES
('Баранець', 'Віталій', 'Євгенійович', 'Київ', '+380-67-111-11-11', 2, 'інформаційних технологій', 'КІ23009Б', TRUE),
('Коваль', 'Андрій', 'Іванович', 'Львів', '+380-50-222-22-22', 1, 'економіки', 'ЕК2401', FALSE),
('Мельник', 'Олена', 'Петрівна', 'Одеса', '+380-63-333-33-33', 3, 'інформаційних технологій', 'КІ2205', TRUE),
('Шевченко', 'Дмитро', 'Васильович', 'Київ', '+380-97-444-44-44', 4, 'аграрного менеджменту', 'АМ2101', FALSE),
('Бондар', 'Марія', 'Олегівна', 'Харків', '+380-66-555-55-55', 2, 'економіки', 'ЕК2302', FALSE),
('Ткаченко', 'Сергій', 'Миколайович', 'Дніпро', '+380-68-666-66-66', 1, 'інформаційних технологій', 'КІ2410', FALSE),
('Мороз', 'Анна', 'Вікторівна', 'Вінниця', '+380-50-777-77-77', 3, 'аграрного менеджменту', 'АМ2202', TRUE),
('Кравченко', 'Артем', 'Павлович', 'Полтава', '+380-67-888-88-88', 2, 'інформаційних технологій', 'КІ23009Б', FALSE),
('Олійник', 'Світлана', 'Михайлівна', 'Київ', '+380-93-999-99-99', 4, 'економіки', 'ЕК2103', TRUE),
('Павленко', 'Максим', 'Юрійович', 'Суми', '+380-66-000-00-00', 3, 'інформаційних технологій', 'КІ2212', FALSE),
('Лисенко', 'Юлія', 'Володимирівна', 'Чернігів', '+380-67-123-45-67', 1, 'аграрного менеджменту', 'АМ2405', FALSE);

INSERT INTO exam_results (student_id, subject_id, grade) VALUES
(1, 1, 5), (1, 2, 4), (2, 3, 3), (3, 1, 5), (4, 2, 2), (5, 3, 4), (6, 1, 4), (7, 2, 5), (8, 3, 2), (9, 1, 3);