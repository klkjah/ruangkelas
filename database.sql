-- SQL for RUANGKELAS School Website
-- Drop tables if exist
DROP TABLE IF EXISTS attendance, submissions, assignments, subjects, users;

-- Users table
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    name VARCHAR(100) NOT NULL,
    role ENUM('teacher','student') NOT NULL
);

-- Subjects table
CREATE TABLE subjects (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    teacher_id INT,
    FOREIGN KEY (teacher_id) REFERENCES users(id) ON DELETE SET NULL
);

-- Assignments table
CREATE TABLE assignments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    subject_id INT NOT NULL,
    title VARCHAR(100) NOT NULL,
    description TEXT,
    due_date DATE,
    created_by INT,
    FOREIGN KEY (subject_id) REFERENCES subjects(id) ON DELETE CASCADE,
    FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE SET NULL
);

-- Submissions table
CREATE TABLE submissions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    assignment_id INT NOT NULL,
    student_id INT NOT NULL,
    file_path VARCHAR(255) NOT NULL,
    submitted_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (assignment_id) REFERENCES assignments(id) ON DELETE CASCADE,
    FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Attendance table
CREATE TABLE attendance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    date DATE NOT NULL,
    status ENUM('hadir','izin','sakit') NOT NULL,
    UNIQUE KEY unique_attendance (student_id, date),
    FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Seed users (1 teacher, 40 students)
INSERT INTO users (username, password, name, role) VALUES
('guru1', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Budi Guru', 'teacher');

-- 40 students
INSERT INTO users (username, password, name, role) VALUES
('murid1', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Murid 1', 'student'),
('murid2', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 2', 'student'),
('murid3', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 3', 'student'),
('murid4', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 4', 'student'),
('murid5', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 5', 'student'),
('murid6', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 6', 'student'),
('murid7', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 7', 'student'),
('murid8', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 8', 'student'),
('murid9', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 9', 'student'),
('murid10', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 10', 'student'),
('murid11', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 11', 'student'),
('murid12', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 12', 'student'),
('murid13', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 13', 'student'),
('murid14', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 14', 'student'),
('murid15', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 15', 'student'),
('murid16', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 16', 'student'),
('murid17', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 17', 'student'),
('murid18', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 18', 'student'),
('murid19', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 19', 'student'),
('murid20', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 20', 'student'),
('murid21', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 21', 'student'),
('murid22', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 22', 'student'),
('murid23', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 23', 'student'),
('murid24', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 24', 'student'),
('murid25', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 25', 'student'),
('murid26', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 26', 'student'),
('murid27', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 27', 'student'),
('murid28', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 28', 'student'),
('murid29', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 29', 'student'),
('murid30', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 30', 'student'),
('murid31', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 31', 'student'),
('murid32', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 32', 'student'),
('murid33', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 33', 'student'),
('murid34', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 34', 'student'),
('murid35', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 35', 'student'),
('murid36', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 36', 'student'),
('murid37', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 37', 'student'),
('murid38', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 38', 'student'),
('murid39', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 39', 'student'),
('murid40', '$2y$10$Qe6QwQwQwQwQwQwQwQwQwOQwQwQwQwQwQwQwQwQwQwQwQwQwQw', 'Murid 40', 'student');

-- Seed subjects
INSERT INTO subjects (name, teacher_id) VALUES
('Matematika', 1),
('Bahasa Indonesia', 1),
('IPA', 1),
('IPS', 1);

-- Seed assignments
INSERT INTO assignments (subject_id, title, description, due_date, created_by) VALUES
(1, 'PR Matematika 1', 'Kerjakan soal halaman 10-12', '2025-10-20', 1),
(2, 'PR Bahasa Indonesia 1', 'Buat ringkasan cerita', '2025-10-21', 1),
(3, 'PR IPA 1', 'Laporan percobaan sains', '2025-10-22', 1);

-- Example attendance (for murid1)
INSERT INTO attendance (student_id, date, status) VALUES
(2, '2025-10-14', 'hadir');
