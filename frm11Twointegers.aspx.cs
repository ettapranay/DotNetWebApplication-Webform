using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class frm11Twointegers : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSUBMIT_Click(object sender, EventArgs e)
        {
            int FirstNumber, SecondNumber;
            FirstNumber = Convert.ToInt32(txtFirstNumber.Text);
            SecondNumber = Convert.ToInt32(txtSecondNumber.Text);

            if (FirstNumber == SecondNumber)

            {
                lblMessage.Text = FirstNumber + "AND" + SecondNumber + "   Are Equal";
            }
            if (FirstNumber != SecondNumber)
            {
                lblMessage.Text = FirstNumber + "    And " + SecondNumber + "    Are Not Equal";
            }
        }
    }
}