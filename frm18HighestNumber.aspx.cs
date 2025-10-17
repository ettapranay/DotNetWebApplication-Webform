using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class frmHighestNumber : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Check_Click(object sender, EventArgs e)
        {
            //int FirstNumber, SecondNumber, ThirdNumber;
            //FirstNumber=Convert.ToInt32(txtFirstNumber.Text);
            //SecondNumber = Convert.ToInt32(txtSecondNumber.Text);
            //ThirdNumber = Convert.ToInt32(txtThirdNumber.Text);

            //if (FirstNumber > SecondNumber && FirstNumber > ThirdNumber)
            //{
            //    lblmessage.Text = txtFirstNumber.Text + "is a highest Number";
            //}
            //else if (SecondNumber > FirstNumber && SecondNumber > ThirdNumber)
            //{
            //    lblmessage.Text = txtSecondNumber.Text + "is a highest Number";
            //}
            //else
            //{
            //    lblmessage.Text = txtThirdNumber.Text + "is a highest Number";
            //}

            int i1, i2,total;
            bool b;
            b = int.TryParse(txtFirstNumber.Text, out i1);
            // b2 = int.TryParse(txtSecondNumber.Text, out i2);
            if (b == false)
            {
                lblmessage.Text = "Enter A Number to FirstNumber";
                lblmessage.ForeColor = System.Drawing.Color.Red;
                return;
            }
            b = int.TryParse(txtSecondNumber.Text, out i2);
            if (b == false)
            {
                lblmessage.Text = "Enter A Number to SecondNumber";
                lblmessage.ForeColor = System.Drawing.Color.Red;
                return;
            }
            else
            {
                total = i1 + i2;
                lblTotal.Text = total.ToString();
                lblmessage.Text = "total calculated successfully";
                lblmessage.ForeColor = System.Drawing.Color.Green;
            }


        }
    }
}