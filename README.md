## Documentacion - Examen 

hola 

- mi examen esta compuesto por 11 tablas en total las cuales estan compuestas por: 

# Titulo

- ID (conexion con titulo_libro_fk que esta ubicada en la tabla "Libro")
- titulos_libro 

# editorial 

- ID (conexion con editorial_fk que esta ubicada en la tabla "Libro")
-  tipo_texto (expositivo y argumentativo)

# categoria

- ID (conexion con categoria_fk que esta ubicada en la tabla "Libro")
- nombre_categoria (romance,comedia,fantasia,terror,accion)

# cantidad 

-ID (conexion con cantidad_fk que esta ubicada en la tabla "Libro")
- cantidad_libro 

# Autores 

-ID (conexion con autores_fk que esta ubicada en la tabla "Libro")
- nombre
- fecha_nacimiento 
- nacionalidad 

# libros 

-ID (principal)
- titulo_libro_fk
- autores_fk 
- editorial_fk
- categoria_fk 
- fecha_publicacion_fk
- precio_fk 
- cantidad_fk 
- ISBN_fk 
- clientes_fk 

# ISBN 

- ID (conexion con ISBN_fk que esta ubicada en la tabla "Libros")
- id_isbn

# Clientes 

- ID (conexion con autores_fk que esta ubicada en la tabla "Libro")
- nombre
- correo_ electronico 
- telefono
- direccion 
- pedidos_fk

# Pedidos 

- ID (conexion con pedidos_fk que esta ubicada en la tabla "Clientes")
- varios_libros 
- cantidad
- estado 
- fecha_compra
- precio_fk 
- transaccion_fk 

# Precio 

- ID (conexion con precio_fk que esta ubicada en la tabla "Pedidos")
- valor_libro

# Transacciones 

- ID (conexion con transacciones_fk que esta ubicada en la tabla "Pedidos")
- metodo_pago
- monto_total
- fecha_transaccion

