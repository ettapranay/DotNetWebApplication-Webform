using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class frm8ArthmaticOperation : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnCalculate_Click(object sender, EventArgs e)
        {
            int firstnumber, secondnumber,addtion,subcration,multiplication,division,modulus;

            firstnumber=Convert.ToInt32(txtFirstNumber.Text);
            secondnumber=Convert.ToInt32(txtSecondNumber.Text);

            addtion=firstnumber+secondnumber;
            subcration=firstnumber-secondnumber;
            multiplication=firstnumber*secondnumber;
            division=firstnumber/secondnumber;
            modulus=firstnumber%secondnumber;

            lblResult.Text = txtFirstNumber.Text + "+" + txtSecondNumber.Text + "=" + Convert.ToString(addtion) + "<br/>" + txtFirstNumber.Text + "-" + txtSecondNumber.Text + "=" + Convert.ToString(subcration) + "<br/>" + txtFirstNumber.Text + "*" + txtSecondNumber.Text + "=" + Convert.ToString(multiplication) + "<br/>" + txtFirstNumber.Text + "/" + txtSecondNumber.Text + "=" + Convert.ToString(division) + "<br/>" + txtFirstNumber.Text + "%" + txtSecondNumber.Text + "=" + Convert.ToString(modulus);


        }
    }
}