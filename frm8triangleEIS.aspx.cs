using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class frm8triangleEIS : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }



        protected void btnSUBMIT_Click(object sender, EventArgs e)
        {
            int Side1, Side2, Side3;
            Side1 = Convert.ToInt32(txtSide1.Text);
            Side2 = Convert.ToInt32(txtSide2.Text);
            Side3 = Convert.ToInt32(txtSide3.Text);


            if (Side1 == Side2 && Side2 == Side3)
            {
                lblMSG.Text = " Equilateral Triangle";
                return;
            }
            if (Side1 == Side2 || Side2 == Side3 || Side3 == Side1)
            {
                lblMSG.Text = " Isosceles  Triangle";
                return;
            }

            else
            {
                lblMSG.Text = "Scalene";
            }
        }
    }
}