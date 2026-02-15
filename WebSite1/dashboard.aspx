<%@ Page Language="C#" AutoEventWireup="true" CodeFile="dashboard.aspx.cs" Inherits="dashboard" %>

<!DOCTYPE html>
<html lang="es">
<head runat="server">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 20px;
            background: #f5f5f5;
        }
        .header {
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            margin-bottom: 20px;
        }
        .content {
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .logout-btn {
            background: #dc3545;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
        }
        .logout-btn:hover {
            background: #c82333;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="header">
            <h1>Bienvenido al Dashboard</h1>
            <p>Usuario: <asp:Label ID="lblUsuario" runat="server" Text=""></asp:Label></p>
            <p>Fecha de login: <asp:Label ID="lblFechaLogin" runat="server" Text=""></asp:Label></p>
            <asp:Button ID="btnLogout" runat="server" Text="Cerrar Sesión" CssClass="logout-btn" OnClick="btnLogout_Click" />
        </div>
        
        <div class="content">
            <h2>Contenido Protegido</h2>
            <p>Esta página solo es accesible para usuarios autenticados.</p>
            
            <h3>Información de la Sesión:</h3>
            <ul>
                <li>ID de Sesión: <asp:Label ID="lblSessionID" runat="server" Text=""></asp:Label></li>
                <li>Estado: <asp:Label ID="lblEstado" runat="server" Text="Activa"></asp:Label></li>
                <li>Tiempo restante: <asp:Label ID="lblTiempoRestante" runat="server" Text=""></asp:Label></li>
            </ul>
        </div>
    </form>
</body>
</html>
