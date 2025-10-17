using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class frmEvenOddNumber : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnCheck_Click(object sender, EventArgs e)
        {
            int number;
            number = Convert.ToInt32(txtEvenOdd.Text);

            if (number % 2 == 0)
            {
                lblCheck.Text = "Given number is Even";
            }
            else
            {
                lblCheck.Text = "Given number is Odd";
                return;
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            int Age;
            Age = Convert.ToInt32(txtVoterAge.Text);

            if (Age >= 18)
            {
                lblVoter.Text = "Voter is Eligible";
            }
            else
            {
                lblVoter.Text = "Voter is not Eligible";
            }
        }
    }
}