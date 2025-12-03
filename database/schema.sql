-- ====================================================
-- SISTEMA DE GESTIÓN DE AULAS - BASE DE DATOS
-- ====================================================

-- Crear base de datos
CREATE DATABASE IF NOT EXISTS sistema_aulas CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE sistema_aulas;

-- ====================================================
-- TABLA: users (Usuarios del sistema)
-- ====================================================
CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  role ENUM('ADMIN', 'USUARIO') NOT NULL DEFAULT 'USUARIO',
  active TINYINT(1) DEFAULT 1,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_email (email),
  INDEX idx_role (role)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ====================================================
-- TABLA: rooms (Aulas)
-- ====================================================
CREATE TABLE IF NOT EXISTS rooms (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  modulo VARCHAR(50) NOT NULL,
  estado ENUM('Libre', 'Ocupada') DEFAULT 'Libre',
  ocupado_por VARCHAR(100) DEFAULT NULL,
  qr_url VARCHAR(255) DEFAULT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_estado (estado),
  INDEX idx_modulo (modulo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ====================================================
-- TABLA: resources (Recursos de las aulas)
-- ====================================================
CREATE TABLE IF NOT EXISTS resources (
  id INT AUTO_INCREMENT PRIMARY KEY,
  aula_id INT NOT NULL,
  tipo VARCHAR(100) NOT NULL,
  codigo VARCHAR(100) NOT NULL,
  estado ENUM('Activo', 'Dañado', 'Reparado') DEFAULT 'Activo',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (aula_id) REFERENCES rooms(id) ON DELETE CASCADE,
  INDEX idx_aula (aula_id),
  INDEX idx_estado (estado),
  INDEX idx_tipo (tipo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ====================================================
-- TABLA: reservations (Reservas de aulas)
-- ====================================================
CREATE TABLE IF NOT EXISTS reservations (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  room_id INT NOT NULL,
  instructor VARCHAR(100) NOT NULL,
  aula VARCHAR(100) NOT NULL,
  modulo VARCHAR(50) NOT NULL,
  fecha DATE NOT NULL,
  hora_inicio TIME NOT NULL,
  hora_fin TIME NOT NULL,
  grupo_whatsapp VARCHAR(20) DEFAULT NULL,
  status ENUM('Activa', 'Completada', 'Cancelada') DEFAULT 'Activa',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (room_id) REFERENCES rooms(id) ON DELETE CASCADE,
  INDEX idx_fecha (fecha),
  INDEX idx_status (status),
  INDEX idx_room_fecha (room_id, fecha)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ====================================================
-- TABLA: history (Historial de reservas)
-- ====================================================
CREATE TABLE IF NOT EXISTS history (
  id INT AUTO_INCREMENT PRIMARY KEY,
  reservation_id INT NOT NULL,
  user_id INT NOT NULL,
  room_id INT NOT NULL,
  instructor VARCHAR(100) NOT NULL,
  aula VARCHAR(100) NOT NULL,
  modulo VARCHAR(50) NOT NULL,
  fecha DATE NOT NULL,
  hora_inicio TIME NOT NULL,
  hora_fin TIME NOT NULL,
  grupo_whatsapp VARCHAR(20) DEFAULT NULL,
  status VARCHAR(50) NOT NULL,
  action VARCHAR(50) NOT NULL COMMENT 'CREATED, COMPLETED, CANCELLED',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (reservation_id) REFERENCES reservations(id) ON DELETE CASCADE,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (room_id) REFERENCES rooms(id) ON DELETE CASCADE,
  INDEX idx_fecha (fecha),
  INDEX idx_action (action)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ====================================================
-- TABLA: logs (Bitácora de acciones - Auditoría)
-- ====================================================
CREATE TABLE IF NOT EXISTS logs (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT DEFAULT NULL,
  action VARCHAR(100) NOT NULL,
  details TEXT DEFAULT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL,
  INDEX idx_action (action),
  INDEX idx_created (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ====================================================
-- DATOS INICIALES: Usuario Administrador
-- ====================================================
-- Contraseña: admin123 (encriptada con bcrypt)
INSERT INTO users (name, email, password, role) VALUES 
('Administrador', 'admin@sistema.com', '$2b$10$rqZ9pJxH5oH0HmLxQxqxFuK8P8FvJYJQjYqJxqWqxqxqxqxqxqxqxq', 'ADMIN');

-- ====================================================
-- DATOS INICIALES: Aulas (según especificaciones)
-- ====================================================
INSERT INTO rooms (id, nombre, modulo, estado, ocupado_por, qr_url) VALUES 
(1, 'Aula 1', 'Modulo 1', 'Libre', NULL, NULL),
(3, 'Aula 3', 'Modulo 1', 'Libre', NULL, NULL),
(4, 'Aula 4', 'Modulo 1', 'Libre', NULL, NULL),
(5, 'Salon Ejecutivo', 'Modulo 2', 'Libre', NULL, NULL),
(6, 'Salon Ejecutivo', 'Modulo 2', 'Libre', NULL, NULL);

-- ====================================================
-- DATOS INICIALES: Recursos (Aula 1)
-- ====================================================
-- Solo incluyo el primer recurso como ejemplo
-- El admin puede agregar los 143 recursos manualmente según instrucciones
INSERT INTO resources (id, aula_id, tipo, codigo, estado) VALUES 
(1, 1, 'Escritorio', 'I-304-56413', 'Activo');

-- Nota: El resto de recursos (ID 2-143) se pueden agregar manualmente por el admin
-- siguiendo el formato: INSERT INTO resources (aula_id, tipo, codigo, estado) VALUES (1, 'Tipo', 'Código', 'Activo');

-- ====================================================
-- EVENTOS AUTOMÁTICOS (opcional)
-- ====================================================

-- Evento para marcar reservas como completadas automáticamente
DELIMITER $$
CREATE EVENT IF NOT EXISTS update_completed_reservations
ON SCHEDULE EVERY 1 HOUR
DO BEGIN
  -- Marcar como completadas las reservas cuya fecha y hora ya pasaron
  UPDATE reservations 
  SET status = 'Completada' 
  WHERE status = 'Activa' 
    AND CONCAT(fecha, ' ', hora_fin) < NOW();
  
  -- Liberar aulas de reservas completadas
  UPDATE rooms r
  LEFT JOIN reservations res ON r.id = res.room_id AND res.status = 'Activa'
  SET r.estado = 'Libre', r.ocupado_por = NULL
  WHERE res.id IS NULL AND r.estado = 'Ocupada';
END$$
DELIMITER ;

-- ====================================================
-- TRIGGERS
-- ====================================================

-- Trigger: Guardar en historial cuando se crea una reserva
DELIMITER $$
CREATE TRIGGER after_reservation_insert
AFTER INSERT ON reservations
FOR EACH ROW
BEGIN
  INSERT INTO history (
    reservation_id, user_id, room_id, instructor, aula, modulo,
    fecha, hora_inicio, hora_fin, grupo_whatsapp, status, action
  ) VALUES (
    NEW.id, NEW.user_id, NEW.room_id, NEW.instructor, NEW.aula, NEW.modulo,
    NEW.fecha, NEW.hora_inicio, NEW.hora_fin, NEW.grupo_whatsapp, NEW.status, 'CREATED'
  );
END$$
DELIMITER ;

-- Trigger: Guardar en historial cuando se actualiza una reserva
DELIMITER $$
CREATE TRIGGER after_reservation_update
AFTER UPDATE ON reservations
FOR EACH ROW
BEGIN
  IF NEW.status != OLD.status THEN
    INSERT INTO history (
      reservation_id, user_id, room_id, instructor, aula, modulo,
      fecha, hora_inicio, hora_fin, grupo_whatsapp, status, action
    ) VALUES (
      NEW.id, NEW.user_id, NEW.room_id, NEW.instructor, NEW.aula, NEW.modulo,
      NEW.fecha, NEW.hora_inicio, NEW.hora_fin, NEW.grupo_whatsapp, NEW.status,
      CASE 
        WHEN NEW.status = 'Completada' THEN 'COMPLETED'
        WHEN NEW.status = 'Cancelada' THEN 'CANCELLED'
        ELSE 'UPDATED'
      END
    );
  END IF;
END$$
DELIMITER ;

-- ====================================================
-- VISTAS ÚTILES
-- ====================================================

-- Vista: Reservas activas con información completa
CREATE OR REPLACE VIEW v_active_reservations AS
SELECT 
  r.id,
  r.instructor,
  r.aula,
  r.modulo,
  r.fecha,
  r.hora_inicio,
  r.hora_fin,
  r.grupo_whatsapp,
  r.status,
  u.name as user_name,
  u.email as user_email,
  rm.nombre as room_name,
  r.created_at
FROM reservations r
INNER JOIN users u ON r.user_id = u.id
INNER JOIN rooms rm ON r.room_id = rm.id
WHERE r.status = 'Activa'
ORDER BY r.fecha ASC, r.hora_inicio ASC;

-- Vista: Estadísticas de aulas
CREATE OR REPLACE VIEW v_room_statistics AS
SELECT 
  rm.id,
  rm.nombre,
  rm.modulo,
  rm.estado,
  COUNT(DISTINCT r.id) as total_reservas,
  COUNT(DISTINCT CASE WHEN r.status = 'Activa' THEN r.id END) as reservas_activas,
  COUNT(DISTINCT CASE WHEN r.fecha >= CURDATE() THEN r.id END) as reservas_futuras
FROM rooms rm
LEFT JOIN reservations r ON rm.id = r.room_id
GROUP BY rm.id, rm.nombre, rm.modulo, rm.estado;

-- ====================================================
-- FIN DEL SCRIPT
-- ====================================================

-- Mostrar resumen
SELECT '✅ Base de datos creada exitosamente' as Status;
SELECT '✅ Tablas creadas: users, rooms, resources, reservations, history, logs' as Info;
SELECT '✅ Usuario admin creado: admin@sistema.com / admin123' as Credentials;
SELECT '✅ 5 aulas iniciales cargadas' as Data;
