CREATE DATABASE IF NOT EXISTS elegance_salon;
USE elegance_salon;

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    password VARCHAR(255) NOT NULL,
    address TEXT,
    role ENUM('user', 'admin', 'staff') DEFAULT 'user',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_role (role),
    INDEX idx_email (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS staff (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    position VARCHAR(100) NOT NULL,
    schedule VARCHAR(255),
    bio TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_user_id (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS services (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    duration INT NOT NULL COMMENT 'Duration in minutes',
    price_min DECIMAL(10,2) NOT NULL,
    price_max DECIMAL(10,2) NOT NULL,
    category VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_category (category)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS appointments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    service_id INT NOT NULL,
    staff_id INT DEFAULT NULL,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    status ENUM('pending', 'confirmed', 'completed', 'cancelled') DEFAULT 'pending',
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (service_id) REFERENCES services(id) ON DELETE CASCADE,
    FOREIGN KEY (staff_id) REFERENCES staff(id) ON DELETE SET NULL,
    INDEX idx_user_id (user_id),
    INDEX idx_staff_id (staff_id),
    INDEX idx_appointment_date (appointment_date),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS payments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(50) DEFAULT 'Pending',
    payment_status ENUM('pending', 'paid', 'refunded') DEFAULT 'pending',
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (appointment_id) REFERENCES appointments(id) ON DELETE CASCADE,
    INDEX idx_appointment_id (appointment_id),
    INDEX idx_payment_status (payment_status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS inventory (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    current_stock INT DEFAULT 0,
    reorder_level INT DEFAULT 10,
    supplier VARCHAR(100),
    cost DECIMAL(10,2),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_product_name (product_name),
    INDEX idx_current_stock (current_stock)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS contact_messages (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    subject VARCHAR(200),
    message TEXT NOT NULL,
    status ENUM('unread', 'read', 'replied') DEFAULT 'unread',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_status (status),
    INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO users (first_name, last_name, email, phone, password, role) VALUES
('Admin', 'User', 'admin@elegancesalon.com', '(555) 123-4567', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin');

INSERT INTO users (first_name, last_name, email, phone, password, role) VALUES
('Sarah', 'Johnson', 'sarah.johnson@elegancesalon.com', '(555) 111-2222', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'staff'),
('Michael', 'Brown', 'michael.brown@elegancesalon.com', '(555) 222-3333', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'staff'),
('Emily', 'Davis', 'emily.davis@elegancesalon.com', '(555) 333-4444', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'staff'),
('David', 'Wilson', 'david.wilson@elegancesalon.com', '(555) 444-5555', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'staff');

INSERT INTO staff (user_id, position, schedule) VALUES
(2, 'Senior Stylist', 'Mon-Fri, 9am-5pm'),
(3, 'Color Specialist', 'Tue-Sat, 10am-6pm'),
(4, 'Nail Technician', 'Mon-Fri, 9am-5pm'),
(5, 'Esthetician', 'Wed-Sun, 10am-6pm');

INSERT INTO services (name, description, duration, price_min, price_max, category) VALUES
('Haircut & Styling', 'Professional haircuts and styling for men and women. Includes consultation, wash, cut, and styling.', 60, 35.00, 75.00, 'Hair Services'),
('Hair Coloring', 'Custom hair coloring services including highlights, balayage, and full color. Professional color consultation included.', 120, 60.00, 150.00, 'Hair Services'),
('Manicure', 'Classic and gel manicures with a wide range of polish options. Includes nail shaping, cuticle care, and hand massage.', 45, 25.00, 45.00, 'Nail Services'),
('Pedicure', 'Relaxing pedicures to keep your feet looking and feeling great. Includes foot soak, exfoliation, and massage.', 60, 35.00, 60.00, 'Nail Services'),
('Facial Treatment', 'Customized facial treatments for all skin types. Includes cleansing, exfoliation, mask, and moisturizing.', 75, 50.00, 100.00, 'Skin Care'),
('Makeup Application', 'Professional makeup for events, photoshoots, or special occasions. Includes consultation and full application.', 60, 45.00, 90.00, 'Makeup');

INSERT INTO inventory (product_name, category, current_stock, reorder_level, supplier, cost) VALUES
('Professional Shampoo', 'Hair Care', 5, 10, 'Beauty Supplies Inc.', 8.50),
('Professional Conditioner', 'Hair Care', 8, 10, 'Beauty Supplies Inc.', 9.25),
('Hair Color - Various Shades', 'Hair Care', 15, 20, 'Professional Color Co.', 12.75),
('Nail Polish - Assorted', 'Nail Care', 25, 15, 'Nail Pro Distributors', 4.75),
('Nail Polish Remover', 'Nail Care', 3, 5, 'Nail Pro Distributors', 6.00),
('Facial Masks', 'Skin Care', 12, 10, 'Spa Essentials Ltd.', 15.50),
('Moisturizer', 'Skin Care', 8, 10, 'Spa Essentials Ltd.', 22.00),
('Makeup Brushes Set', 'Makeup', 6, 5, 'Beauty Tools Supply', 35.00);

INSERT INTO users (first_name, last_name, email, phone, password, address, role) VALUES
('Jessica', 'Smith', 'jessica.smith@example.com', '(555) 123-4567', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '123 Main Street, Apt 4B, New York, NY 10001', 'user'),
('Robert', 'Johnson', 'robert.johnson@example.com', '(555) 234-5678', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '456 Oak Avenue, Los Angeles, CA 90001', 'user'),
('Amanda', 'Lee', 'amanda.lee@example.com', '(555) 345-6789', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '789 Pine Road, Chicago, IL 60601', 'user');

INSERT INTO appointments (user_id, service_id, staff_id, appointment_date, appointment_time, status, notes) VALUES
(6, 1, 1, CURDATE(), '09:00:00', 'confirmed', 'Regular customer, prefers shorter length'),
(7, 3, 3, CURDATE(), '10:30:00', 'confirmed', 'First time client'),
(8, 5, 4, CURDATE(), '14:00:00', 'pending', 'Has sensitive skin'),
(6, 2, 2, DATE_ADD(CURDATE(), INTERVAL 1 DAY), '11:00:00', 'confirmed', 'Wants balayage highlights'),
(7, 4, 3, DATE_ADD(CURDATE(), INTERVAL 2 DAY), '15:00:00', 'pending', 'Prefers gel polish');

INSERT INTO payments (appointment_id, amount, payment_method, payment_status) VALUES
(1, 55.00, 'Credit Card', 'paid'),
(2, 35.00, 'Cash', 'paid');

CREATE OR REPLACE VIEW appointment_details AS
SELECT 
    a.id,
    a.appointment_date,
    a.appointment_time,
    a.status,
    a.notes,
    CONCAT(u.first_name, ' ', u.last_name) AS client_name,
    u.email AS client_email,
    u.phone AS client_phone,
    s.name AS service_name,
    s.duration AS service_duration,
    s.price_min,
    s.price_max,
    CONCAT(su.first_name, ' ', su.last_name) AS staff_name,
    st.position AS staff_position
FROM appointments a
JOIN users u ON a.user_id = u.id
JOIN services s ON a.service_id = s.id
LEFT JOIN staff st ON a.staff_id = st.id
LEFT JOIN users su ON st.user_id = su.id;

CREATE OR REPLACE VIEW staff_schedule AS
SELECT 
    st.id AS staff_id,
    CONCAT(u.first_name, ' ', u.last_name) AS staff_name,
    st.position,
    st.schedule,
    COUNT(a.id) AS total_appointments,
    COUNT(CASE WHEN a.status = 'completed' THEN 1 END) AS completed_appointments
FROM staff st
JOIN users u ON st.user_id = u.id
LEFT JOIN appointments a ON st.id = a.staff_id
GROUP BY st.id, u.first_name, u.last_name, st.position, st.schedule;


USE elegance_salon;

ALTER TABLE staff 
ADD COLUMN  verification_code VARCHAR(100) DEFAULT NULL,
ADD COLUMN is_verified TINYINT(1) DEFAULT 0,
ADD COLUMN application_status ENUM('pending', 'approved', 'rejected') DEFAULT 'approved',
ADD COLUMN application_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
ADD COLUMN resume_text TEXT DEFAULT NULL,
ADD COLUMN  experience_years INT DEFAULT 0,
ADD COLUMN specializations TEXT DEFAULT NULL,
ADD COLUMN staff_references TEXT DEFAULT NULL;



USE elegance_salon;

CREATE TABLE IF NOT EXISTS staff_applications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    position VARCHAR(100) NOT NULL,
    experience_years INT DEFAULT 0,
    specializations TEXT,
    resume_text TEXT,
    `references` TEXT,
    schedule VARCHAR(255),
    status ENUM('pending', 'approved', 'rejected') DEFAULT 'pending',
    applied_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    reviewed_date TIMESTAMP NULL,
    reviewed_by INT NULL,
    notes TEXT,
    FOREIGN KEY (reviewed_by) REFERENCES users(id) ON DELETE SET NULL,
    INDEX idx_email (email),
    INDEX idx_status (status),
    INDEX idx_applied_date (applied_date)
);



use elegance_salon;

CREATE TABLE IF NOT EXISTS notifications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    type VARCHAR(50) NOT NULL,
    title VARCHAR(255) NOT NULL,
    message TEXT NOT NULL,
    is_read TINYINT(1) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_user_id (user_id),
    INDEX idx_is_read (is_read),
    INDEX idx_type (type)
);


use elegance_salon;

UPDATE staff 
SET application_status = 'approved',
    is_verified = 1,
    experience_years = 0
WHERE application_status IS NULL;

use elegance_salon;

INSERT INTO staff_applications 
(first_name, last_name, email, phone, position, experience_years, specializations, resume_text, `references`, schedule, status) 
VALUES
('Sarah', 'Johnson', 'sarah-johnson@example.com', '555-0101', 'Senior Stylist', 8, 
 'Balayage, Hair Extensions, Bridal Styling', 
 'Experienced senior stylist with over 8 years in the beauty industry. Certified in advanced color techniques and hair extensions. Passionate about creating beautiful transformations and building lasting client relationships.',
 'Jane Doe - Manager, Beauty House Salon - 555-0201. Available for reference.\nMike Smith - Salon Owner, Glamour Studio - 555-0202',
 'Tuesday-Saturday, 10am-6pm', 'pending'),
 
('Michael', 'Chen', 'michael.chen@example.com', '555-0102', 'Nail Technician', 5,
 'Gel Nails, Nail Art, Pedicures',
 'Detail-oriented nail technician with 5 years of experience. Specialized in intricate nail art designs and gel applications. Licensed and certified in all nail services.',
 'Linda Park - Owner, Nail Haven - 555-0203\nKaren Lee - Manager, Perfect Polish - 555-0204',
 'Monday-Friday, 9am-5pm', 'pending'),

('Emily', 'Rodriguez', 'emily.rodriguez@example.com', '555-0103', 'Esthetician', 3,
 'Facials, Chemical Peels, Microdermabrasion',
 'Licensed esthetician with 3 years of experience in skin care. Specialized in anti-aging treatments and acne management. Committed to helping clients achieve healthy, glowing skin.',
 'Dr. Susan Brown - Dermatologist, Clear Skin Clinic - 555-0205',
 'Flexible, prefer weekday afternoons', 'pending');

use elegance_salon;

CREATE OR REPLACE VIEW pending_applications AS
SELECT 
    sa.id,
    sa.first_name,
    sa.last_name,
    sa.email,
    sa.phone,
    sa.position,
    sa.experience_years,
    sa.specializations,
    sa.schedule,
    sa.applied_date,
    DATEDIFF(CURRENT_DATE, DATE(sa.applied_date)) as days_pending
FROM staff_applications sa
WHERE sa.status = 'pending'
ORDER BY sa.applied_date ASC;

-- View for admin notifications summary
CREATE OR REPLACE VIEW notification_summary AS
SELECT 
    u.id as user_id,
    CONCAT(u.first_name, ' ', u.last_name) as admin_name,
    COUNT(n.id) as total_notifications,
    SUM(CASE WHEN n.is_read = 0 THEN 1 ELSE 0 END) as unread_count,
    SUM(CASE WHEN n.type = 'staff_application' THEN 1 ELSE 0 END) as application_notifications
FROM users u
LEFT JOIN notifications n ON u.id = n.user_id
WHERE u.role = 'admin'
GROUP BY u.id;


CREATE PROCEDURE approve_staff_application(
    IN app_id INT,
    IN admin_id INT,
    IN default_password VARCHAR(255)
)
BEGIN
    DECLARE app_email VARCHAR(100)
    DECLARE app_first_name VARCHAR(100)
    DECLARE app_last_name VARCHAR(100)
    DECLARE app_phone VARCHAR(20)
    DECLARE app_position VARCHAR(100)
    DECLARE app_schedule VARCHAR(255)
    DECLARE app_experience INT
    DECLARE app_specializations TEXT,
    DECLARE new_user_id INT;
    
    -- Get application details
    SELECT email, first_name, last_name, phone, position, schedule, experience_years, specializations
    INTO app_email, app_first_name, app_last_name, app_phone, app_position, app_schedule, app_experience, app_specializations
    FROM staff_applications 
    WHERE id = app_id AND status = 'pending';
    
    IF app_email IS NOT NULL THEN

        INSERT INTO users (first_name, last_name, email, phone, password, role)
        VALUES (app_first_name, app_last_name, app_email, app_phone, default_password, 'staff');
        
        SET new_user_id = LAST_INSERT_ID();
        
        -- Create staff record
        INSERT INTO staff (user_id, position, schedule, experience_years, specializations)
        VALUES (new_user_id, app_position, app_schedule, app_experience, app_specializations);
        
        -- Update application status
        UPDATE staff_applications
        SET status = 'approved',
            reviewed_date = CURRENT_TIMESTAMP,
            reviewed_by = admin_id
        WHERE id = app_id;
        
        -- Create notification for new staff member
        INSERT INTO notifications (user_id, type, title, message)
        VALUES (new_user_id, 'application_approved', 'Welcome to Elegance Salon!',
                CONCAT('Your application has been approved. Login with email: ', app_email, ' and password: staff123'));
        
        SELECT 'Application approved successfully' as message, new_user_id as user_id;
    

-- Procedure to reject staff application
CREATE PROCEDURE reject_staff_application(
    IN app_id INT,
    IN admin_id INT,
    IN rejection_reason TEXT
)
BEGIN
    UPDATE staff_applications
    SET status = 'rejected',
        reviewed_date = CURRENT_TIMESTAMP,
        reviewed_by = admin_id,
        notes = rejection_reason
    WHERE id = app_id AND status = 'pending',
    
    IF ROW_COUNT() > 0 THEN
        SELECT 'Application rejected successfully' as message,
    ELSE
        SELECT 'Application not found or already processed' as message,
    END IF;
END ;

-- Procedure to get staff application statistics
CREATE PROCEDURE get_application_stats()
BEGIN
    SELECT 
        COUNT(*) as total_applications,
        SUM(CASE WHEN status = 'pending' THEN 1 ELSE 0 END) as pending_count,
        SUM(CASE WHEN status = 'approved' THEN 1 ELSE 0 END) as approved_count,
        SUM(CASE WHEN status = 'rejected' THEN 1 ELSE 0 END) as rejected_count,
        AVG(DATEDIFF(reviewed_date, applied_date)) as avg_review_days
    FROM staff_applications;
END //

DELIMITER ;

-- ============================================
-- 8. CREATE TRIGGERS FOR AUTOMATIC ACTIONS
-- ============================================

DELIMITER //

-- Trigger to notify admins when new application is submitted
CREATE TRIGGER notify_admins_new_application
AFTER INSERT ON staff_applications
FOR EACH ROW
BEGIN
    INSERT INTO notifications (user_id, type, title, message)
    SELECT id, 'staff_application', 'New Staff Application',
           CONCAT('New application from ', NEW.first_name, ' ', NEW.last_name, ' for ', NEW.position, ' position')
    FROM users 
    WHERE role = 'admin';
END //

-- Trigger to clean up old notifications (optional)
CREATE TRIGGER cleanup_old_notifications
AFTER INSERT ON notifications
FOR EACH ROW
BEGIN
    -- Delete read notifications older than 30 days
    DELETE FROM notifications 
    WHERE is_read = 1 
    AND created_at < DATE_SUB(NOW(), INTERVAL 30 DAY);
END //

DELIMITER ;

-- ============================================
-- 9. GRANT NECESSARY PERMISSIONS (if needed)
-- ============================================

-- Uncomment if you need to grant specific permissions
/*
GRANT SELECT, INSERT, UPDATE ON elegance_salon.staff_applications TO 'your_db_user'@'localhost';
GRANT SELECT, INSERT, UPDATE ON elegance_salon.notifications TO 'your_db_user'@'localhost';
GRANT EXECUTE ON PROCEDURE elegance_salon.approve_staff_application TO 'your_db_user'@'localhost';
GRANT EXECUTE ON PROCEDURE elegance_salon.reject_staff_application TO 'your_db_user'@'localhost';
*/

-- ============================================
-- 10. VERIFICATION AND TESTING QUERIES
-- ============================================

-- Check if tables were created successfully
SELECT 
    'staff_applications' as table_name,
    COUNT(*) as record_count
FROM staff_applications
UNION ALL
SELECT 
    'notifications' as table_name,
    COUNT(*) as record_count
FROM notifications;

-- Check staff table updates
SHOW COLUMNS FROM staff LIKE '%application%';
SHOW COLUMNS FROM staff LIKE '%experience%';
SHOW COLUMNS FROM staff LIKE '%specialization%';

-- List all views created
SHOW FULL TABLES WHERE table_type = 'VIEW';

-- List all procedures created
SHOW PROCEDURE STATUS WHERE Db = 'elegance_salon';

-- ============================================
-- 11. INDEXES FOR PERFORMANCE
-- ============================================

-- Add indexes if they don't exist
ALTER TABLE staff_applications 
ADD INDEX idx_position (position),
ADD INDEX idx_reviewed_by (reviewed_by);

ALTER TABLE notifications
ADD INDEX idx_created_at (created_at);

-- ============================================
-- COMPLETION MESSAGE
-- ============================================

SELECT 'Database update completed successfully!' as status,
       'Staff registration system tables and features have been added' as message,
       NOW() as timestamp;