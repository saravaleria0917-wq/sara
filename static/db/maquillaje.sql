CREATE DATABASE IF NOT EXISTS maquillaje;

USE maquillaje;

CREATE TABLE IF NOT EXISTS tipos_maquillaje (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(255) NOT NULL
);

INSERT INTO tipos_maquillaje (nombre, descripcion) VALUES
('Maquillaje natural', 'Busca un aspecto fresco y sencillo para el día a día.'),
('Maquillaje de noche', 'Utiliza colores más intensos y definidos para ocasiones especiales.'),
('Maquillaje de ojos', 'Incluye sombras, delineador y máscara de pestañas.'),
('Maquillaje de labios', 'Utiliza productos como labiales, brillos y delineadores.');