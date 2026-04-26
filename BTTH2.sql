CREATE TABLE authors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    birth_year INT,
    nationality VARCHAR(100)
);

CREATE TABLE books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    book_name VARCHAR(255) NOT NULL,
    category VARCHAR(100),
    author_id INT,
    price DECIMAL(10, 2) NOT NULL DEFAULT 0,
    publish_year INT,
    CONSTRAINT fk_author FOREIGN KEY (author_id) REFERENCES authors(id),
    CONSTRAINT chk_price CHECK (price >= 0)
);

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone VARCHAR(20) UNIQUE NOT NULL,
    registration_date DATE DEFAULT (CURRENT_DATE)
);

INSERT INTO authors (full_name, birth_year, nationality) VALUES 
('Nguyen Van A', 1859, 'British'),
('Tran Thi B', 1955, 'Vietnam'),
('Le Van C', 1888, 'American');

INSERT INTO books (book_name, category, author_id, price, publish_year) VALUES 
('Sherlock Holmes', 'Trinh thám', 1, 120000, 1887),
('Sherlock Holmes', 'Trinh thám', 1, 150000, 1902),
('Mắt Biếc', 'Văn học', 2, 95000, 1990),
('Tuổi Thơ', 'Văn học', 2, 80000, 2008),
('Kinh doanh', 'Kỹ năng', 3, 110000, 1936),
('Tài Chính', 'Kỹ năng', 3, 105000, 1948),
('Lịch sử', 'Văn học', 2, 125000, 2010);

INSERT INTO customers (full_name, email, phone) VALUES 
('Nguyen Van A', 'an.nguyen@gmail.com', '0901234567'),
('Tran Thi B', 'binh.tran@yahoo.com', '0912345678'),
('Le Van C', 'cuong.le@outlook.com', '0988776655'),
('Pham Minh D', 'duc.pham@gmail.com', '0933445566'),
('Hoang Lan C', 'chi.hoang@hotmail.com', '0944556677');