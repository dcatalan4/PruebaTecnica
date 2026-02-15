<%@ Page Language="C#" AutoEventWireup="true" CodeFile="dashboard.aspx.cs" Inherits="dashboard" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Dashboard</title>
    <style>
        body { font-family: Arial; margin: 20px; background: #f5f5f5; }
        .header { background: white; padding: 20px; border-radius: 8px; margin-bottom: 20px; }
        .content { background: white; padding: 20px; border-radius: 8px; }
        .logout-btn { background: #dc3545; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="header">
            <h1>Dashboard</h1>
            <p>Usuario: <asp:Label ID="lblUsuario" runat="server" Text=""></asp:Label></p>
            <asp:Button ID="btnLogout" runat="server" Text="Cerrar Sesion" CssClass="logout-btn" OnClick="btnLogout_Click" />
        </div>
        
        <div class="content">
            <h2>Contenido controladoo</h2>
            <p>Esta pagina solo es accesible para usuarios autenticados</p>
        </div>
    </form>
</body>
</html>
