using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class txtSwapNumber : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            lblmessage.Text="Hello: "+txtName.Text;
        }

        protected void btnSwap_Click(object sender, EventArgs e)
        {
            int FirstNumber, SecondNumber,temp;
            FirstNumber  = Convert.ToInt32(txtFirstNumber.Text);
            SecondNumber = Convert.ToInt32(txtSecondNumber.Text);

            temp = FirstNumber;
            FirstNumber = SecondNumber;
            SecondNumber = temp;

            lblFirstNumber.Text = FirstNumber.ToString();
            lblSecondNumber.Text = SecondNumber.ToString();

        }

        protected void btnDivision_Click(object sender, EventArgs e)
        {
            


            double FNum, SNum;
            double Total;
            FNum = Convert.ToInt32(txtFirstNumber.Text);
            SNum = Convert.ToInt32(txtSecondNumber.Text);
            Total = FNum / SNum;
            lblDivisionDouble.Text = Total.ToString();


            decimal FNumber, SNumber;
            decimal decimalTotal;
            FNumber = Convert.ToInt32(txtFirstNumber.Text);
            SNumber = Convert.ToInt32(txtSecondNumber.Text);
            decimalTotal = FNumber / SNumber;
            lblDivisionDecimal.Text = decimalTotal.ToString();



            float FirstNumber, SecondNumber;
            float FloatTotal;
            FirstNumber = Convert.ToInt32(txtFirstNumber.Text);
            SecondNumber = Convert.ToInt32(txtSecondNumber.Text);
            FloatTotal = FirstNumber / SecondNumber;
            lblDivisionFloat.Text = FloatTotal.ToString();
        }
    }
}