using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class frm13CheckPositiveOrNegative : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }


        protected void btnSUBMIT_Click(object sender, EventArgs e)
        {
            Double Digit;
            Digit = Convert.ToDouble(txtDigit.Text);
            if (Digit > 0)
            {
                lblMessage.Text = Digit + " " + "Is A Positive Number";
            }
            if (Digit < 0)
            {
                lblMessage.Text = Digit + " " + "Is A Negative Number";
            }
        }
    }
}