using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class frm14LeapYear : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSUBMIT_Click(object sender, EventArgs e)
        {
            int Year;
            Year = Convert.ToInt32(txtYear.Text);
            if (Year % 4 == 0)
            {
                lblMSG.Text = Year + "  " + "Is A Leap Year";
            }
            else
            {
                lblMSG.Text = Year + "  " + "Is Not A Leap Year";
            }
        }
    }
}