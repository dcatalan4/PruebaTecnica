using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

public partial class login : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            lblMensaje.Text = "";
            lblExito.Text = "";
        }
    }

    protected void cvUsuarioLength_ServerValidate(object source, System.Web.UI.WebControls.ServerValidateEventArgs args)
    {
        args.IsValid = args.Value.Trim().Length >= 3;
    }

    protected void cvPasswordLength_ServerValidate(object source, System.Web.UI.WebControls.ServerValidateEventArgs args)
    {
        args.IsValid = args.Value.Length >= 6;
    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        // Limpiar mensajes anteriores
        lblMensaje.Text = "";
        lblExito.Text = "";

        // Validaciones del lado del servidor
        if (string.IsNullOrEmpty(txtUsuario.Text.Trim()))
        {
            lblMensaje.Text = "El usuario es obligatorio";
            return;
        }

        if (txtUsuario.Text.Trim().Length < 3)
        {
            lblMensaje.Text = "El usuario debe tener al menos 3 caracteres";
            return;
        }

        if (string.IsNullOrEmpty(txtPassword.Text))
        {
            lblMensaje.Text = "La contraseña es obligatoria";
            return;
        }

        if (txtPassword.Text.Length < 6)
        {
            lblMensaje.Text = "La contraseña debe tener al menos 6 caracteres";
            return;
        }

        // Validación de caracteres especiales (opcional)
        if (txtUsuario.Text.Contains("'") || txtUsuario.Text.Contains("\"") || 
            txtUsuario.Text.Contains(";") || txtUsuario.Text.Contains("--"))
        {
            lblMensaje.Text = "El usuario contiene caracteres no válidos";
            return;
        }

        // Intentar autenticación
        try
        {
            if (ValidarUsuario(txtUsuario.Text.Trim(), txtPassword.Text))
            {
                // Login exitoso
                lblExito.Text = "¡Login exitoso! Bienvenido " + txtUsuario.Text;
                
                // Guardar en sesión
                Session["usuario"] = txtUsuario.Text.Trim();
                Session["login_time"] = DateTime.Now;
                
                // Redirigir después de 2 segundos
                ClientScript.RegisterStartupScript(this.GetType(), "redirect", 
                    "setTimeout(function(){ window.location.href = 'dashboard.aspx'; }, 2000);", true);
            }
            else
            {
                lblMensaje.Text = "Usuario o contraseña incorrectos";
            }
        }
        catch (Exception ex)
        {
            lblMensaje.Text = "Error del sistema. Por favor intente más tarde.";
            // En producción, registrar el error: log.Error(ex);
        }
    }

    private bool ValidarUsuario(string usuario, string password)
    {
        // Simulación de base de datos - en producción usar conexión real
        // Usuarios de ejemplo (en producción usar hashes de contraseñas)
        var usuariosValidos = new[]
        {
            new { Usuario = "admin", Password = "123456" },
            new { Usuario = "juan", Password = "abcdef" },
            new { Usuario = "maria", Password = "password123" }
        };

        // Buscar usuario
        foreach (var user in usuariosValidos)
        {
            if (user.Usuario.Equals(usuario, StringComparison.OrdinalIgnoreCase) && 
                user.Password == password)
            {
                return true;
            }
        }

        return false;

        // Ejemplo de cómo sería con base de datos SQL Server:
        /*
        string connectionString = "Data Source=.;Initial Catalog=MiDB;Integrated Security=True";
        
        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            string query = "SELECT COUNT(*) FROM Usuarios WHERE Usuario = @Usuario AND Password = @Password AND Activo = 1";
            
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@Usuario", usuario);
                cmd.Parameters.AddWithValue("@Password", password); // En producción usar hash
                
                conn.Open();
                int count = Convert.ToInt32(cmd.ExecuteScalar());
                
                return count > 0;
            }
        }
        */
    }
}
