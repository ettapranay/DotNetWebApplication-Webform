using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class frm16Integer : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSUBMIT_Click(object sender, EventArgs e)
        {
            int Integer;
            Integer = Convert.ToInt32(txtInteger.Text);
            if (Integer == 0)
            {
                lblMsg.Text = "0";
                return;
            }
            else if (Integer < 0)
            {
                lblMsg.Text = "-1";
                return;
            }
            else if (Integer > 0)
            {
                lblMsg.Text = "1";
            }
        }
    }
}