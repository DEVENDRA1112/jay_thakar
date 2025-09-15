using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Form_redirect_session_masterpage
{
    public partial class logout : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
                // Clear session and abandon it
            Session.Clear();
            Session.Abandon();

            // Redirect to login page after logout
            Response.Redirect("WebForm3.aspx"); 
        }
    }
}