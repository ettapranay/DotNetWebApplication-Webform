using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class frm20Admission : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnCHECK_Click(object sender, EventArgs e)
        {
            int Mathematics, Physics, Chemistry, Total;
            Mathematics = Convert.ToInt32(txtMathematics.Text);
            Physics = Convert.ToInt32(txtPhysics.Text);
            Chemistry = Convert.ToInt32(txtChemistry.Text);


            Total = Mathematics + Physics + Chemistry;
            txtTotal.Text = Total.ToString();

            //  Total = Convert.ToInt32(txtTotal.Text);


            if (Mathematics > 100 || Physics > 100 || Chemistry > 100)

            {
                lblMSG.Text = "Not ELEIGIBLE For Admission";
            }
            else if (Mathematics >= 65 && Physics >= 55 && Chemistry >= 50 && ((Mathematics + Physics + Chemistry) >= 140))
            {
                lblMSG.Text = "Eligible For Admission";
            }
            else
            {
                lblMSG.Text = " NOT ELEIGIBLE";
            }
        }
        }
}