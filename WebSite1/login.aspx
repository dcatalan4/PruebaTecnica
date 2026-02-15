<%@ Page Language="C#" AutoEventWireup="true" CodeFile="login.aspx.cs" Inherits="login" %>

<!DOCTYPE html>
<html lang="es">
<head runat="server">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login ASP.NET</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f0f0f0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        
        .login-box {
            background: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            width: 300px;
        }
        
        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 20px;
        }
        
        .form-group {
            margin-bottom: 15px;
        }
        
        label {
            display: block;
            margin-bottom: 5px;
            color: #555;
        }
        
        input {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            box-sizing: border-box;
        }
        
        button {
            width: 100%;
            padding: 12px;
            background: #007bff;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
        }
        
        button:hover {
            background: #0056b3;
        }
        
        .error {
            color: red;
            font-size: 12px;
            margin-top: 5px;
        }
        
        .input-error {
            border-color: red;
        }
        
        .success {
            color: green;
            text-align: center;
            margin-bottom: 15px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-box">
            <h2>Iniciar Sesión ASP.NET</h2>
            
            <asp:Label ID="lblMensaje" runat="server" CssClass="error" Text=""></asp:Label>
            <asp:Label ID="lblExito" runat="server" CssClass="success" Text=""></asp:Label>
            
            <div class="form-group">
                <asp:Label ID="lblUsuario" runat="server" Text="Usuario:"></asp:Label>
                <asp:TextBox ID="txtUsuario" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvUsuario" runat="server" 
                    ControlToValidate="txtUsuario" 
                    ErrorMessage="El usuario es obligatorio" 
                    CssClass="error" 
                    Display="Dynamic"></asp:RequiredFieldValidator>
                <asp:CustomValidator ID="cvUsuarioLength" runat="server" 
                    ControlToValidate="txtUsuario" 
                    ErrorMessage="El usuario debe tener al menos 3 caracteres" 
                    CssClass="error" 
                    Display="Dynamic" 
                    OnServerValidate="cvUsuarioLength_ServerValidate"></asp:CustomValidator>
            </div>
            
            <div class="form-group">
                <asp:Label ID="lblPassword" runat="server" Text="Contraseña:"></asp:Label>
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvPassword" runat="server" 
                    ControlToValidate="txtPassword" 
                    ErrorMessage="La contraseña es obligatoria" 
                    CssClass="error" 
                    Display="Dynamic"></asp:RequiredFieldValidator>
                <asp:CustomValidator ID="cvPasswordLength" runat="server" 
                    ControlToValidate="txtPassword" 
                    ErrorMessage="La contraseña debe tener al menos 6 caracteres" 
                    CssClass="error" 
                    Display="Dynamic" 
                    OnServerValidate="cvPasswordLength_ServerValidate"></asp:CustomValidator>
            </div>
            
            <asp:Button ID="btnLogin" runat="server" Text="Iniciar Sesión" OnClick="btnLogin_Click" />
        </div>
    </form>
</body>
</html>
