using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class frm21QuadraticEquation : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSUBMIT_Click(object sender, EventArgs e)
        {
            double A, B, C, result;
            A = Convert.ToDouble(txtA.Text);
            B = Convert.ToDouble(txtB.Text);
            C = Convert.ToDouble(txtC.Text);

            result = (B * B) - 4 * (A * C);

            if (result == 0)
            {
                lblMessage.Text = "one root";
                return;
            }
            else if (result > 0)
            {
                lblMessage.Text = "real roots";
                return;

            }
            else if (result < 0)
            {
                lblMessage.Text = "imaginary roots";

            }
        }
    }
}