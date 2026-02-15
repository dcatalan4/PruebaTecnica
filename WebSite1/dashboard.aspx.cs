using System;
using System.Web.UI;

public partial class dashboard : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // Verificar si el usuario está autenticado
        if (Session["usuario"] == null)
        {
            Response.Redirect("login.aspx");
            return;
        }

        if (!IsPostBack)
        {
            // Mostrar información del usuario
            lblUsuario.Text = Session["usuario"].ToString();
            lblFechaLogin.Text = Convert.ToDateTime(Session["login_time"]).ToString("dd/MM/yyyy HH:mm:ss");
            lblSessionID.Text = Session.SessionID;
            
            // Calcular tiempo restante de sesión
            TimeSpan tiempoRestante = Session.Timeout - (DateTime.Now - Convert.ToDateTime(Session["login_time"]));
            lblTiempoRestante.Text = string.Format("{0} minutos", (int)tiempoRestante.TotalMinutes);
        }
    }

    protected void btnLogout_Click(object sender, EventArgs e)
    {
        // Limpiar sesión
        Session.Clear();
        Session.Abandon();
        
        // Redirigir al login
        Response.Redirect("login.aspx");
    }
}
