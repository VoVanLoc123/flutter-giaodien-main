-- Tạo database và bảng users cho đăng nhập/đăng ký
CREATE DATABASE IF NOT EXISTS flutter
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE flutter;

DROP TABLE IF EXISTS messages;
DROP TABLE IF EXISTS conversations;
DROP TABLE IF EXISTS offers;
DROP TABLE IF EXISTS trips;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  role ENUM('traveler', 'guide') NOT NULL DEFAULT 'traveler',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE trips (
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(255) NOT NULL,
  duration VARCHAR(50),
  price DECIMAL(10,2),
  location VARCHAR(255),
  image_url VARCHAR(500),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE offers (
  id INT AUTO_INCREMENT PRIMARY KEY,
  sender_email VARCHAR(255) NOT NULL,
  fee DECIMAL(10,2) NOT NULL,
  offer_text TEXT NOT NULL,
  trip_title VARCHAR(255),
  trip_location VARCHAR(255),
  status ENUM('pending', 'accepted', 'rejected') NOT NULL DEFAULT 'pending',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Thêm user mẫu với mật khẩu đã hash bằng bcrypt
-- password gốc: 1234567890
INSERT INTO users (first_name, last_name, email, password_hash, role)
VALUES (
  'Test',
  'User',
  'user@test.com',
  '$2b$10$qgfr906uNfh.EfDmwK4vLO7YoKu3FpQ/xsf6oTc2SjoAXuPnC8zWu',
  'traveler'
);

-- Thêm user mẫu với mật khẩu đã hash bằng bcrypt
-- password gốc: 1234567890
INSERT INTO users (first_name, last_name, email, password_hash, role)
VALUES (
  'Guide',
  'Test',
  'guide@test.com',
  '$2b$10$qgfr906uNfh.EfDmwK4vLO7YoKu3FpQ/xsf6oTc2SjoAXuPnC8zWu',
  'guide'
);

-- Thêm user mẫu thứ 3
INSERT INTO users (first_name, last_name, email, password_hash, role)
VALUES (
  'Jonathan',
  'Parker',
  'jonathan@test.com',
  '$2b$10$qgfr906uNfh.EfDmwK4vLO7YoKu3FpQ/xsf6oTc2SjoAXuPnC8zWu',
  'guide'
);

-- Thêm trips mẫu
INSERT INTO trips (title, duration, price, location, image_url)
VALUES 
  ('Danang - Ba Na - Hoi An Tour', '3 days', 400.00, 'Danang, Vietnam', 'assets/images/sunrise.png'),
  ('Ho Chi Minh City Discovery', '2 days', 350.00, 'Ho Chi Minh City, Vietnam', 'assets/images/patrick.png'),
  ('Danang Beach & Culture', '2 days', 380.00, 'Danang, Vietnam', 'assets/images/sunrise.png'),
  ('Saigon Street Food Tour', '1 day', 150.00, 'Ho Chi Minh City, Vietnam', 'assets/images/patrick.png'),
  ('Hoi An Ancient Town Walking', '1 day', 120.00, 'Hoi An, Vietnam', 'assets/images/sunrise.png'),
  ('Mekong Delta Adventure', '2 days', 320.00, 'Hochiminh, Vietnam', 'assets/images/patrick.png'),
  ('Vietnam Cultural Experience', '3 days', 450.00, 'Hochiminh, Vietnam', 'assets/images/sunrise.png');

-- Thêm offer mẫu
INSERT INTO offers (sender_email, fee, offer_text, trip_title, trip_location)
VALUES (
  'user@test.com',
  15.00,
  'I can show you the best food and hidden spots in Danang.',
  'Danang City Tour',
  'Danang, Vietnam'
);

-- Thêm columns cho profile management
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone VARCHAR(20);
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);

-- Tạo bảng conversations
CREATE TABLE conversations (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user1_email VARCHAR(255) NOT NULL,
  user2_email VARCHAR(255) NOT NULL,
  user1_name VARCHAR(200),
  user2_name VARCHAR(200),
  user1_avatar VARCHAR(500),
  user2_avatar VARCHAR(500),
  last_message TEXT,
  last_message_time TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY unique_conversation (user1_email, user2_email),
  INDEX idx_user1 (user1_email),
  INDEX idx_user2 (user2_email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tạo bảng messages
CREATE TABLE messages (
  id INT AUTO_INCREMENT PRIMARY KEY,
  conversation_id INT NOT NULL,
  sender_email VARCHAR(255) NOT NULL,
  receiver_email VARCHAR(255) NOT NULL,
  content TEXT NOT NULL,
  is_read BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (conversation_id) REFERENCES conversations(id) ON DELETE CASCADE,
  INDEX idx_conversation (conversation_id),
  INDEX idx_sender (sender_email),
  INDEX idx_receiver (receiver_email),
  INDEX idx_created (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE notifications (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_email VARCHAR(255) NOT NULL,
  title VARCHAR(255) NOT NULL,
  body TEXT,
  type VARCHAR(50) DEFAULT 'general',
  link VARCHAR(255),
  is_read BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_user_email (user_email),
  INDEX idx_is_read (is_read)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Thêm thông báo mẫu
INSERT INTO notifications (user_email, title, body, type, link, is_read, created_at)
VALUES
  ('user@test.com', 'Tin nhắn mới từ Guide Test', 'Xin chào! Tôi là hướng dẫn viên chuyên về tour Đà Nẵng', 'chat', '/chat/1', TRUE, DATE_SUB(NOW(), INTERVAL 5 DAY)),
  ('user@test.com', 'Tin nhắn mới từ Guide Test', 'Tuyệt vời! Tour của tôi bao gồm: Ba Na Hills, Hội An, và bãi biển Mỹ Khê', 'chat', '/chat/1', TRUE, DATE_SUB(NOW(), INTERVAL 4 DAY)),
  ('user@test.com', 'Tin nhắn mới từ jonathan@test.com', 'Tour 2 ngày có giá 350 USD. Chúng ta sẽ tham quan Bến Thành, Chinatown, và tòa nhà Bitexco', 'chat', '/chat/2', TRUE, DATE_SUB(NOW(), INTERVAL 22 HOUR)),
  ('user@test.com', 'Thông báo mới', 'Chúng tôi đã cập nhật lịch trình chuyến đi của bạn.', 'general', NULL, FALSE, DATE_SUB(NOW(), INTERVAL 1 HOUR));

-- Thêm cuộc trò chuyện mẫu 1
INSERT INTO conversations (user1_email, user2_email, user1_name, user2_name, user1_avatar, user2_avatar, last_message, last_message_time)
VALUES (
  'user@test.com',
  'guide@test.com',
  'Test User',
  'Guide Test',
  'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?q=80&w=200&auto=format&fit=crop',
  'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?q=80&w=200&auto=format&fit=crop',
  'Bạn có thể đưa tôi tham quan những địa điểm này không?',
  NOW()
);

-- Thêm tin nhắn mẫu cho cuộc trò chuyện 1
INSERT INTO messages (conversation_id, sender_email, receiver_email, content, is_read, created_at)
VALUES 
(1, 'guide@test.com', 'user@test.com', 'Xin chào! Tôi là hướng dẫn viên chuyên về tour Đà Nẵng', TRUE, DATE_SUB(NOW(), INTERVAL 5 DAY)),
(1, 'user@test.com', 'guide@test.com', 'Chào bạn! Tôi muốn đặt tour Đà Nẵng 3 ngày', FALSE, DATE_SUB(NOW(), INTERVAL 4 DAY)),
(1, 'guide@test.com', 'user@test.com', 'Tuyệt vời! Tour của tôi bao gồm: Ba Na Hills, Hội An, và bãi biển Mỹ Khê', TRUE, DATE_SUB(NOW(), INTERVAL 4 DAY)),
(1, 'guide@test.com', 'user@test.com', 'Giá là 400 USD/người, bao gồm xe, hướng dẫn và ăn trưa', TRUE, DATE_SUB(NOW(), INTERVAL 3 DAY)),
(1, 'user@test.com', 'guide@test.com', 'Tuyệt quá! Bạn có thể đưa tôi tham quan những địa điểm này không?', FALSE, DATE_SUB(NOW(), INTERVAL 2 DAY));

-- Thêm cuộc trò chuyện mẫu 2  
INSERT INTO conversations (user1_email, user2_email, user1_name, user2_name, user1_avatar, user2_avatar, last_message, last_message_time)
VALUES (
  'user@test.com',
  'jonathan@test.com',
  'Test User',
  'Jonathan Parker',
  'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?q=80&w=200&auto=format&fit=crop',
  'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?q=80&w=200&auto=format&fit=crop',
  'Mình gặp nhau ở đâu ngày mai?',
  NOW()
);

-- Thêm tin nhắn mẫu cho cuộc trò chuyện 2
INSERT INTO messages (conversation_id, sender_email, receiver_email, content, is_read, created_at)
VALUES 
(2, 'user@test.com', 'jonathan@test.com', 'Chào! Bạn có thể hướng dẫn tour Hồ Chí Minh không?', TRUE, DATE_SUB(NOW(), INTERVAL 1 DAY)),
(2, 'jonathan@test.com', 'user@test.com', 'Có chứ! Tôi có tour 2 ngày ở Hồ Chí Minh rất tuyệt', TRUE, DATE_SUB(NOW(), INTERVAL 23 HOUR)),
(2, 'user@test.com', 'jonathan@test.com', 'Giá bao nhiêu vậy?', TRUE, DATE_SUB(NOW(), INTERVAL 23 HOUR)),
(2, 'jonathan@test.com', 'user@test.com', 'Tour 2 ngày có giá 350 USD. Chúng ta sẽ tham quan Bến Thành, Chinatown, và tòa nhà Bitexco', TRUE, DATE_SUB(NOW(), INTERVAL 22 HOUR)),
(2, 'jonathan@test.com', 'user@test.com', 'Mình gặp nhau ở đâu ngày mai?', FALSE, DATE_SUB(NOW(), INTERVAL 1 HOUR));
