using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using static System.Net.Mime.MediaTypeNames;

namespace MyWebApp1
{
    public partial class frmCalculationNumbers : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnCalculate_Click(object sender, EventArgs e)
        {
            int FNum, SNum, Value,Calculate;
            FNum = Convert.ToInt32(txtFirstNumber.Text);
            SNum = Convert.ToInt32(txtSecondNumber.Text);
            Value= ddlOperationType.SelectedIndex;

            if (Value == 0)
            {
                Calculate = FNum + SNum;
                lblResult.Text = Calculate.ToString();
                lblMessage.Text = ddlOperationType.SelectedValue.ToString() + " " + "Operation is Done";
                return;
            }
            else if (Value == 1)
            {
                Calculate = FNum - SNum;
                lblResult.Text = Calculate.ToString();
                lblMessage.Text = ddlOperationType.SelectedValue.ToString() + " " + "Operation is Done";
                return;
            }
            else if (Value == 2)
            {
                Calculate = FNum * SNum;
                lblResult.Text = Calculate.ToString();
                lblMessage.Text = ddlOperationType.SelectedValue.ToString() + " " + "Operation is Done";
                return;
            }
            else
            {
                Calculate = FNum / SNum;
                lblResult.Text = Calculate.ToString();
                lblMessage.Text = ddlOperationType.SelectedValue.ToString() + " " + "Operation is Done";
                return;
            }

             
        }
    }
}