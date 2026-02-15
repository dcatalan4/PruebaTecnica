# Proyecto WebSite1 - Login ASP.NET

## Descripción

Aplicación web ASP.NET Web Forms con sistema de autenticación completo.

## Archivos del Proyecto

- **login.aspx** - Página de login con validadores ASP.NET
- **login.aspx.cs** - Lógica del servidor con validaciones robustas
- **dashboard.aspx** - Página protegida para usuarios autenticados
- **dashboard.aspx.cs** - Gestión de sesión y logout
- **web.config** - Configuración de autenticación y sesión

## Características de Validación

### Validadores ASP.NET
- **RequiredFieldValidator**: Campos obligatorios
- **CustomValidator**: Validación de longitud personalizada

### Validaciones del Servidor
- Usuario mínimo 3 caracteres
- Contraseña mínimo 6 caracteres
- Prevención SQL Injection
- Autenticación contra base de datos simulada
- Manejo de errores y excepciones

## Usuarios de Prueba

| Usuario | Contraseña |
|---------|------------|
| admin   | 123456     |
| juan    | abcdef     |
| maria   | password123|

## Flujo de Autenticación

1. **Validación Cliente**: Validadores ASP.NET
2. **Validación Servidor**: Métodos personalizados
3. **Autenticación**: Verificación de credenciales
4. **Sesión**: Creación de variables de sesión
5. **Redirección**: Dashboard protegido

## Seguridad Implementada

- ✅ Validación de entrada
- ✅ Sanitización de datos
- ✅ Manejo de sesiones seguras
- ✅ Protección contra inyección SQL
- ✅ Autenticación Forms
- ✅ Timeout de sesión

## Para Desplegar

1. Configurar IIS con .NET Framework 4.5+
2. Copiar archivos al directorio virtual
3. Configurar conexión a base de datos si es necesaria
4. Probar con usuarios de ejemplo

## Mejoras Futuras

- Conexión a base de datos real
- Hash de contraseñas
- Recuperación de contraseña
- Registro de usuarios
- Autenticación con roles
