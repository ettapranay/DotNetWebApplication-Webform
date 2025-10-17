using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class frmUserDetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Submit_Click(object sender, EventArgs e)
        {
            if (TxtUsername.Text == "admin" && TxtPassword.Text =="password123")
            {
                lblMessage.Text = "Login Successfully";
                Session["Balance"] = 10000;
                Response.Redirect("frmDashboard.aspx");
            }
            else
            {
                lblMessage.Text = "Invalid UserName";
            }
            
            
        }
    }
}