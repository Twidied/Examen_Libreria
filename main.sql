CREATE TABLE `Libros`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `título_libro_` VARCHAR(100) NOT NULL,
    `autores_fk` BIGINT NOT NULL,
    `editorial_fk` BIGINT NOT NULL,
    `categoría_fk` BIGINT NOT NULL,
    `fecha_publicación` DATETIME NOT NULL,
    `precio_fk` BIGINT NOT NULL,
    `cantidad_fk` BIGINT NOT NULL,
    `ISBN_fk` INT NOT NULL,
    `clientes_fk` BIGINT NOT NULL
);
CREATE TABLE `Autores`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `nombre` VARCHAR(20) NOT NULL,
    `fecha_nacimiento` VARCHAR(15) NOT NULL,
    `nacionalidad` VARCHAR(50) NOT NULL
);
CREATE TABLE `Clientes`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `nombre` VARCHAR(100) NOT NULL,
    `correo_electrónico` VARCHAR(100) NOT NULL,
    `teléfono` VARCHAR(15) NOT NULL,
    `dirección` VARCHAR(100) NOT NULL,
    `pedidos_fk` VARCHAR(255) NOT NULL
);
CREATE TABLE `Pedidos`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `varios_libros` BIGINT NOT NULL,
    `cantidad` VARCHAR(100) NOT NULL,
    `estado` ENUM(
        'pendiente',
        'procesado',
        'completado'
    ) NOT NULL,
    `fecha_compra` VARCHAR(20) NOT NULL,
    `precio_fk` BIGINT NOT NULL,
    `transacciones_fk` BIGINT NOT NULL
);
CREATE TABLE `Transacciones`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `metodo_pago` ENUM(
        'tarjeta de credito',
        'PayPal',
        'nequi.daviplata',
        'bitcoin',
        'efectivo'
    ) NOT NULL,
    `monto_total` VARCHAR(100) NOT NULL,
    `fecha_transaccion` VARCHAR(20) NOT NULL
);
CREATE TABLE `categoria`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `nombre_categoria` ENUM(
        'romance',
        'comedia',
        'fantasia',
        'terror',
        'accion'
    ) NOT NULL
);
CREATE TABLE `ISBN`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `id_isbn` VARCHAR(20) NOT NULL
);
CREATE TABLE `editorial`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `tipo_texto` ENUM('expositivo y argumentativo') NOT NULL
);
CREATE TABLE `cantidad`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `cantidad_libro` BIGINT NOT NULL
);
CREATE TABLE `precio`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `valor_libro` VARCHAR(20) NOT NULL
);
CREATE TABLE `Titulos`(
    `i` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `titulos_libro` BIGINT NOT NULL
);
ALTER TABLE
    `Libros` ADD CONSTRAINT `libros_clientes_fk_foreign` FOREIGN KEY(`clientes_fk`) REFERENCES `Clientes`(`id`);
ALTER TABLE
    `Libros` ADD CONSTRAINT `libros_editorial_fk_foreign` FOREIGN KEY(`editorial_fk`) REFERENCES `editorial`(`id`);
ALTER TABLE
    `Pedidos` ADD CONSTRAINT `pedidos_precio_fk_foreign` FOREIGN KEY(`precio_fk`) REFERENCES `precio`(`id`);
ALTER TABLE
    `Libros` ADD CONSTRAINT `libros_autores_fk_foreign` FOREIGN KEY(`autores_fk`) REFERENCES `Autores`(`id`);
ALTER TABLE
    `cantidad` ADD CONSTRAINT `cantidad_cantidad_libro_foreign` FOREIGN KEY(`cantidad_libro`) REFERENCES `Libros`(`cantidad_fk`);
ALTER TABLE
    `Libros` ADD CONSTRAINT `libros_isbn_fk_foreign` FOREIGN KEY(`ISBN_fk`) REFERENCES `ISBN`(`id`);
ALTER TABLE
    `Pedidos` ADD CONSTRAINT `pedidos_transacciones_fk_foreign` FOREIGN KEY(`transacciones_fk`) REFERENCES `Transacciones`(`id`);
ALTER TABLE
    `Clientes` ADD CONSTRAINT `clientes_pedidos_fk_foreign` FOREIGN KEY(`pedidos_fk`) REFERENCES `Pedidos`(`id`);
ALTER TABLE
    `Libros` ADD CONSTRAINT `libros_título_libro__foreign` FOREIGN KEY(`título_libro_`) REFERENCES `Titulos`(`i`);
ALTER TABLE
    `Libros` ADD CONSTRAINT `libros_categoría_fk_foreign` FOREIGN KEY(`categoría_fk`) REFERENCES `categoria`(`id`);