using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class frm7triangle : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

      

        protected void btnCHECK_Click(object sender, EventArgs e)
        {
            int Angle1, Angle2, Angle3, Total;

            Angle1 = Convert.ToInt32(txtAngle1.Text);
            Angle2 = Convert.ToInt32(txtAngle2.Text);
            Angle3 = Convert.ToInt32(txtAngle3.Text);

            if (Angle1 < 0 || Angle2 < 0 || Angle3 < 0)
            {
                lblMSG.Text = "Angles cannot be negative";
                return;
            }

            if (Angle1 + Angle2 + Angle3 != 180)
            {
                lblMSG.Text = "We cannot form a triangle with these angles";
                return;
            }

            if (Angle1 + Angle2 < Angle3 || Angle2 + Angle3 < Angle1 || Angle3 + Angle1 < Angle2)
            {
                lblMSG.Text = "INVALID ANGLES OF TRIANGLE";
                return;
            }

            Total = Angle1 + Angle2 + Angle3;
            txtTotal.Text = Total.ToString();
            lblMSG.Text = "We Can Form A triangle";
        }
    }
}