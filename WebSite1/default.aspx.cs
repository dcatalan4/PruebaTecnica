using System;
using System.Web.UI;

public partial class default : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // Verificar si el usuario ya está autenticado
        if (Session["usuario"] != null)
        {
            // Si ya está logueado, redirigir al dashboard
            Response.Redirect("dashboard.aspx");
        }
        else
        {
            // Si no está logueado, redirigir al login
            Response.Redirect("login.aspx");
        }
    }
}
