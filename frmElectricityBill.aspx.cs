using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class frmElectricityBill : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnGenerate_Click(object sender, EventArgs e)
        {
             int inputvalue =Convert.ToInt32(txtInput.Text);
            for (int i = 0; i <= inputvalue; i++)
            {
                lblmessage.Text = lblmessage.Text+"<br>"+i;
            }
        }
    }
}