using System;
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

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        lblMensaje.Text = "";
        lblExito.Text = "";

        string usuario = txtUsuario.Text.Trim();
        string password = txtPassword.Text;

        if (string.IsNullOrEmpty(usuario))
        {
            lblMensaje.Text = "Usuario obligatorio";
            return;
        }

        if (string.IsNullOrEmpty(password))
        {
            lblMensaje.Text = "Contraseña obligatoria";
            return;
        }

        try
        {
            if (ValidarUsuario(usuario, password))
            {
                Session["usuario"] = usuario;
                Response.Redirect("dashboard.aspx");
            }
            else
            {
                lblMensaje.Text = "Usuario o contraseña incorrectos";
            }
        }
        catch
        {
            lblMensaje.Text = "Error del sistema";
        }
    }

    private bool ValidarUsuario(string usuario, string password)
    {
        return (usuario == "admin" && password == "123456");
    }
}
