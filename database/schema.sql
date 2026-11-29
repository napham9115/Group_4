CREATE DATABASE IF NOT EXISTS final_group_4
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE final_group_4;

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

-- 3. workflow_steps
CREATE TABLE workflow_steps (
    id INT AUTO_INCREMENT PRIMARY KEY,
    document_type_id INT NOT NULL,
    step_number INT NOT NULL,
    step_name VARCHAR(100) NOT NULL,
    role_required ENUM('ctsv', 'daotao', 'bgh') NOT NULL,
    CONSTRAINT uq_steps_type_number UNIQUE (document_type_id, step_number),
    CONSTRAINT fk_steps_document_types
        FOREIGN KEY (document_type_id) REFERENCES document_types(id)
        ON UPDATE CASCADE ON DELETE CASCADE
);

-- 4. document_requests
CREATE TABLE document_requests (
    id INT AUTO_INCREMENT PRIMARY KEY,
    request_code VARCHAR(20) NOT NULL UNIQUE,
    student_id INT NOT NULL,
    document_type_id INT NOT NULL,
    purpose VARCHAR(255) NOT NULL,
    copies_count INT NOT NULL DEFAULT 1,
    status ENUM('pending', 'processing', 'rejected', 'completed') NOT NULL DEFAULT 'pending',
    current_step_id INT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    completed_at DATETIME NULL,
    CONSTRAINT chk_requests_copies CHECK (copies_count > 0),
    CONSTRAINT fk_requests_student
        FOREIGN KEY (student_id) REFERENCES users(id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_requests_document_types
        FOREIGN KEY (document_type_id) REFERENCES document_types(id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_requests_current_step
        FOREIGN KEY (current_step_id) REFERENCES workflow_steps(id)
        ON UPDATE CASCADE ON DELETE SET NULL,
    INDEX idx_requests_student_status (student_id, status)
);

-- 5. request_attachments
CREATE TABLE request_attachments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    request_id INT NOT NULL,
    file_name VARCHAR(255) NOT NULL,
    file_path VARCHAR(255) NOT NULL,
    uploaded_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_attachments_request
        FOREIGN KEY (request_id) REFERENCES document_requests(id)
        ON UPDATE CASCADE ON DELETE CASCADE
);

-- 6. request_comments
CREATE TABLE request_comments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    request_id INT NOT NULL,
    user_id INT NOT NULL,
    message TEXT NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_comments_request
        FOREIGN KEY (request_id) REFERENCES document_requests(id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_comments_user
        FOREIGN KEY (user_id) REFERENCES users(id)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- 7. approvals (timeline)
CREATE TABLE approvals (
    id INT AUTO_INCREMENT PRIMARY KEY,
    request_id INT NOT NULL,
    workflow_step_id INT NOT NULL,
    approver_id INT NOT NULL,
    action ENUM('approve', 'reject', 'request_info') NOT NULL,
    comment TEXT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_approvals_request
        FOREIGN KEY (request_id) REFERENCES document_requests(id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_approvals_step
        FOREIGN KEY (workflow_step_id) REFERENCES workflow_steps(id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_approvals_approver
        FOREIGN KEY (approver_id) REFERENCES users(id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    INDEX idx_approvals_request (request_id, created_at)
);

-- 8. issued_documents
CREATE TABLE issued_documents (
    id INT AUTO_INCREMENT PRIMARY KEY,
    request_id INT NOT NULL UNIQUE,
    document_number VARCHAR(100) NOT NULL UNIQUE,
    issued_date DATE NOT NULL,
    file_pdf_path VARCHAR(255) NOT NULL,
    signer_id INT NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_issued_request
        FOREIGN KEY (request_id) REFERENCES document_requests(id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_issued_signer
        FOREIGN KEY (signer_id) REFERENCES users(id)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- 9. verification_codes
CREATE TABLE verification_codes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    issued_document_id INT NOT NULL,
    code_string VARCHAR(255) NOT NULL UNIQUE,
    qr_code_path VARCHAR(255) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT 1,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    revoked_at DATETIME NULL,
    CONSTRAINT fk_codes_issued
        FOREIGN KEY (issued_document_id) REFERENCES issued_documents(id)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- 10. notification_logs
CREATE TABLE notification_logs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    related_request_id INT NULL,
    title VARCHAR(200) NOT NULL,
    message TEXT NOT NULL,
    is_read BOOLEAN NOT NULL DEFAULT 0,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_notifications_user
        FOREIGN KEY (user_id) REFERENCES users(id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_notifications_request
        FOREIGN KEY (related_request_id) REFERENCES document_requests(id)
        ON UPDATE CASCADE ON DELETE SET NULL,
    INDEX idx_notifications_user_read (user_id, is_read)
);