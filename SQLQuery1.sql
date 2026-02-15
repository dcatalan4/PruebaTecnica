CREATE DATABASE PruebaTecnica;

    
    -- CREACION
    

    CREATE TABLE PROYECTO (
        IdProyecto INT PRIMARY KEY,
        Nombre NVARCHAR(100) NOT NULL
    );

    CREATE TABLE PRODUCTO (
        IdProducto INT PRIMARY KEY,
        Nombre NVARCHAR(100) NOT NULL
    );

    CREATE TABLE TIPO (
        IdTipo INT PRIMARY KEY,
        Nombre NVARCHAR(100) NOT NULL
    );

    CREATE TABLE TIPO_INFORMACION (
        IdTipoInfo INT PRIMARY KEY,
        Nombre NVARCHAR(100) NOT NULL
    );

    CREATE TABLE PROYECTO_PRODUCTO (
        IdProyecto INT NOT NULL,
        IdProducto INT NOT NULL,
        CONSTRAINT PK_PROYECTO_PRODUCTO PRIMARY KEY (IdProyecto, IdProducto),
        CONSTRAINT FK_PP_PROYECTO FOREIGN KEY (IdProyecto)
            REFERENCES PROYECTO(IdProyecto),
        CONSTRAINT FK_PP_PRODUCTO FOREIGN KEY (IdProducto)
            REFERENCES PRODUCTO(IdProducto)
    );

    CREATE TABLE FORMATO_MENSAJE (
        IdFormato INT PRIMARY KEY,
        IdTipo INT NOT NULL,
        IdTipoInfo INT NOT NULL,
        Nombre NVARCHAR(150) NOT NULL,
        Remitente NVARCHAR(150),
        Asunto NVARCHAR(200),
        CONSTRAINT FK_FM_TIPO FOREIGN KEY (IdTipo)
            REFERENCES TIPO(IdTipo),
        CONSTRAINT FK_FM_TIPO_INFO FOREIGN KEY (IdTipoInfo)
            REFERENCES TIPO_INFORMACION(IdTipoInfo)
    );

    CREATE TABLE MENSAJE (
        IdMensaje INT PRIMARY KEY,
        IdFormato INT NOT NULL,
        IdProyecto INT NOT NULL,
        IdProducto INT NOT NULL,
        CONSTRAINT FK_MENSAJE_FORMATO FOREIGN KEY (IdFormato)
            REFERENCES FORMATO_MENSAJE(IdFormato),
        CONSTRAINT FK_MENSAJE_PROYECTO FOREIGN KEY (IdProyecto)
            REFERENCES PROYECTO(IdProyecto),
        CONSTRAINT FK_MENSAJE_PRODUCTO FOREIGN KEY (IdProducto)
            REFERENCES PRODUCTO(IdProducto)
    );

   
    -- INSERTS
   

    INSERT INTO PROYECTO (IdProyecto, Nombre) VALUES
    (1, 'Premia'),
    (2, 'Konmi'),
    (3, 'Gerencial');

    INSERT INTO PRODUCTO (IdProducto, Nombre) VALUES
    (1, 'Clasica'),
    (2, 'Oro'),
    (3, 'Platinum');

    INSERT INTO PROYECTO_PRODUCTO (IdProyecto, IdProducto) VALUES
    (1,1),(1,2),(1,3),
    (2,1),
    (3,2);

    INSERT INTO TIPO (IdTipo, Nombre) VALUES
    (1,'Texto'),
    (2,'Email'),
    (3,'Notificacion');

    INSERT INTO TIPO_INFORMACION (IdTipoInfo, Nombre) VALUES
    (1,'Bienvenido'),
    (2,'Excelente dia'),
    (3,'Saldo total');

    INSERT INTO FORMATO_MENSAJE 
    (IdFormato, IdTipo, IdTipoInfo, Nombre, Remitente, Asunto)
    VALUES
    (1,2,1,'Formato Bienvenida Email','noreply@empresa.com','Bienvenido a Premia'),
    (2,1,3,'Formato Saldo SMS','Sistema','Saldo Disponible');

    INSERT INTO MENSAJE 
    (IdMensaje, IdFormato, IdProyecto, IdProducto)
    VALUES
    (1,1,1,1),
    (2,1,1,2),
    (3,2,1,3),
    (4,2,2,1);


GO


-- CONSULTAS


-- Productos Proyecto 1
SELECT p.Nombre
FROM PRODUCTO p
INNER JOIN PROYECTO_PRODUCTO pp 
    ON p.IdProducto = pp.IdProducto
WHERE pp.IdProyecto = 1;

-- Mensajes Producto 2
SELECT fm.Nombre
FROM MENSAJE m
INNER JOIN FORMATO_MENSAJE fm 
    ON m.IdFormato = fm.IdFormato
WHERE m.IdProducto = 2;

-- mensajes que no estan en Producto 3
SELECT fm.Nombre
FROM MENSAJE m
INNER JOIN FORMATO_MENSAJE fm 
    ON m.IdFormato = fm.IdFormato
WHERE m.IdProducto <> 3;

-- Productos que NO estan en Proyecto 2
SELECT p.Nombre
FROM PRODUCTO p
WHERE NOT EXISTS (
    SELECT 1
    FROM PROYECTO_PRODUCTO pp
    WHERE pp.IdProducto = p.IdProducto
      AND pp.IdProyecto = 2
);


