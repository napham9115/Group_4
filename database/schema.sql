CREATE DATABASE IF NOT EXISTS final_group_4
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

-- 1. users
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    role ENUM('student', 'ctsv', 'daotao', 'bgh', 'admin') NOT NULL DEFAULT 'student',
    is_active BOOLEAN NOT NULL DEFAULT 1,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- 2. document_types
CREATE TABLE document_types (
    id INT AUTO_INCREMENT PRIMARY KEY,
    type_code VARCHAR(20) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    language ENUM('vi', 'en') NOT NULL DEFAULT 'vi',
    estimated_days INT NOT NULL DEFAULT 3,
    is_active BOOLEAN NOT NULL DEFAULT 1,
    template_file_path VARCHAR(500) NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_doc_types_days CHECK (estimated_days > 0)
);

-- 3. workflow_steps  (step_code dạng CT001-S1, CT001-S2, ...)
CREATE TABLE workflow_steps (
    id INT AUTO_INCREMENT PRIMARY KEY,
    step_code VARCHAR(30) NOT NULL UNIQUE,
    type_code VARCHAR(20) NOT NULL,
    step_number INT NOT NULL,
    step_name VARCHAR(100) NOT NULL,
    role_required ENUM('ctsv', 'daotao', 'bgh') NOT NULL,
    CONSTRAINT uq_steps_type_number UNIQUE (type_code, step_number),
    CONSTRAINT fk_steps_document_types
        FOREIGN KEY (type_code) REFERENCES document_types(type_code)
        ON UPDATE CASCADE ON DELETE CASCADE
);

-- 4. document_requests
CREATE TABLE document_requests (
    id INT AUTO_INCREMENT PRIMARY KEY,
    request_code VARCHAR(20) NOT NULL UNIQUE,
    student_username VARCHAR(50) NOT NULL,
    type_code VARCHAR(20) NOT NULL,
    purpose VARCHAR(255) NOT NULL,
    copies_count INT NOT NULL DEFAULT 1,
    status ENUM('pending', 'processing', 'rejected', 'completed') NOT NULL DEFAULT 'pending',
    current_step_code VARCHAR(30) NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    completed_at DATETIME NULL,
    CONSTRAINT chk_requests_copies CHECK (copies_count > 0),
    CONSTRAINT fk_requests_student
        FOREIGN KEY (student_username) REFERENCES users(username)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_requests_document_types
        FOREIGN KEY (type_code) REFERENCES document_types(type_code)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_requests_current_step
        FOREIGN KEY (current_step_code) REFERENCES workflow_steps(step_code)
        ON UPDATE CASCADE ON DELETE SET NULL,
    INDEX idx_requests_student_status (student_username, status)
);

-- 5. request_attachments
CREATE TABLE request_attachments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    request_code VARCHAR(20) NOT NULL,
    file_name VARCHAR(255) NOT NULL,
    file_path VARCHAR(255) NOT NULL,
    uploaded_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_attachments_request
        FOREIGN KEY (request_code) REFERENCES document_requests(request_code)
        ON UPDATE CASCADE ON DELETE CASCADE
);

-- 6. request_comments
CREATE TABLE request_comments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    request_code VARCHAR(20) NOT NULL,
    username VARCHAR(50) NOT NULL,
    message TEXT NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_comments_request
        FOREIGN KEY (request_code) REFERENCES document_requests(request_code)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_comments_user
        FOREIGN KEY (username) REFERENCES users(username)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- 7. approvals (timeline)
CREATE TABLE approvals (
    id INT AUTO_INCREMENT PRIMARY KEY,
    request_code VARCHAR(20) NOT NULL,
    step_code VARCHAR(30) NOT NULL,
    approver_username VARCHAR(50) NOT NULL,
    action ENUM('approve', 'reject', 'request_info') NOT NULL,
    comment TEXT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_approvals_request
        FOREIGN KEY (request_code) REFERENCES document_requests(request_code)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_approvals_step
        FOREIGN KEY (step_code) REFERENCES workflow_steps(step_code)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_approvals_approver
        FOREIGN KEY (approver_username) REFERENCES users(username)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    INDEX idx_approvals_request (request_code, created_at)
);

-- 8. issued_documents
CREATE TABLE issued_documents (
    id INT AUTO_INCREMENT PRIMARY KEY,
    request_code VARCHAR(20) NOT NULL UNIQUE,
    document_number VARCHAR(100) NOT NULL UNIQUE,
    issued_date DATE NOT NULL,
    file_pdf_path VARCHAR(255) NOT NULL,
    signer_username VARCHAR(50) NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_issued_request
        FOREIGN KEY (request_code) REFERENCES document_requests(request_code)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_issued_signer
        FOREIGN KEY (signer_username) REFERENCES users(username)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- 9. verification_codes
CREATE TABLE verification_codes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    document_number VARCHAR(100) NOT NULL,
    code_string VARCHAR(255) NOT NULL UNIQUE,
    qr_code_path VARCHAR(255) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT 1,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    revoked_at DATETIME NULL,
    CONSTRAINT fk_codes_issued
        FOREIGN KEY (document_number) REFERENCES issued_documents(document_number)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- 10. notification_logs
CREATE TABLE notification_logs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    related_request_code VARCHAR(20) NULL,
    title VARCHAR(200) NOT NULL,
    message TEXT NOT NULL,
    is_read BOOLEAN NOT NULL DEFAULT 0,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_notifications_user
        FOREIGN KEY (username) REFERENCES users(username)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_notifications_request
        FOREIGN KEY (related_request_code) REFERENCES document_requests(request_code)
        ON UPDATE CASCADE ON DELETE SET NULL,
    INDEX idx_notifications_user_read (username, is_read)
);