using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class frm6MultiplicationThreeNumbers : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnCalculate_Click(object sender, EventArgs e)
        {
            int firstnumber,secondnumber,thirdnumber,multiplication;

            firstnumber = Convert.ToInt32(txtfirstNumber.Text);
            secondnumber = Convert.ToInt32(txtSecondNumber.Text);
            thirdnumber = Convert.ToInt32(txtThirdNumber.Text);
            multiplication = firstnumber*secondnumber*thirdnumber;

            lblresult.Text = txtfirstNumber.Text+"*"+txtSecondNumber.Text+"*"+txtThirdNumber.Text+"="+ Convert.ToString(multiplication);
        }
    }
}