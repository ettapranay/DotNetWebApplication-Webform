using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class frmDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            lblMessage.Text = "Balance Amount:"+Session["Balance"].ToString();
        }

        protected void btnwithDrawMoney_Click(object sender, EventArgs e)
        {

        }
    }
}