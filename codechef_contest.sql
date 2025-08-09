CREATE TABLE users (
    user_id INT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100),
    country VARCHAR(50)
);
CREATE TABLE contests (
    contest_id INT PRIMARY KEY,
    contest_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE
);
CREATE TABLE questions (
    question_id INT PRIMARY KEY,
    contest_id INT,
    title VARCHAR(100),
    difficulty VARCHAR(20),
    FOREIGN KEY (contest_id) REFERENCES contests(contest_id)
);
CREATE TABLE submissions (
    submission_id INT PRIMARY KEY,
    user_id INT,
    question_id INT,
    contest_id INT,
    submission_time DATETIME,
    language VARCHAR(30),
    verdict VARCHAR(20), -- e.g., Accepted, Wrong Answer, TLE
    score INT,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (question_id) REFERENCES questions(question_id),
    FOREIGN KEY (contest_id) REFERENCES contests(contest_id)
);
