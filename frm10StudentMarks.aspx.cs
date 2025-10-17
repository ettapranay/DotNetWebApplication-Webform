using System;
using System.Collections.Generic;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class frmStudentMarks : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            int Telugu, Hindi, English, Math, Science, Social, Total;
            double Percentage;
            if (TxtAdmissionNo.Text == "null" || TxtAdmissionNo.Text == "")
            {
                lblMessage.Text = "Enter Valid Admission No";
            }
            if (TxtName.Text == "null" || TxtName.Text == "")
            {
                lblMessage.Text = "Enter Valid Name";
            }
            if (TxtTelugu.Text=="null" || TxtTelugu.Text == "")
            {
                lblMessage.Text = "Enter Valid Marks";
            }
            if (TxtHindi.Text == "null" || TxtHindi.Text == "")
            {
                lblMessage.Text = "Enter Valid Marks";
            }
            if (TxtEnglish.Text == "null" || TxtEnglish.Text == "")
            {
                lblMessage.Text = "Enter Valid Marks";
            }
            if (TxtMath.Text == "null" || TxtMath.Text == "")
            {
                lblMessage.Text = "Enter Valid Marks";
            }
            if (TxtScience.Text == "null" || TxtScience.Text == "")
            {
                lblMessage.Text = "Enter Valid Marks";
            }
            if (TxtSocial.Text == "null" || TxtSocial.Text == "")
            {
                lblMessage.Text = "Enter Valid Marks";
            }
            Telugu = Convert.ToInt32(TxtTelugu.Text);
            if (Telugu < 0 || Telugu > 100)
            {
                lblMessage.Text = "Enter Telugu Marks in 0 to 100 range";
                return;
            }
            if (Telugu >= 40)
            { lblMessage.Text = "PASS";
               lblMessage.ForeColor = System.Drawing.Color.Green;
            }
            else
            { lblMessage.Text = "Fail";
              lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            Hindi = Convert.ToInt32(TxtHindi.Text);
            if (Hindi < 0 || Hindi > 100)
            {
                lblMessage.Text = "Enter Hindi Marks in 0 to 100 range";
                return;
            }
            if (Hindi >= 40)
            {
                lblMessage.Text = "PASS";
                lblMessage.ForeColor = System.Drawing.Color.Green;
            }
            else
            {
                lblMessage.Text = "Fail";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }
            English = Convert.ToInt32(TxtEnglish.Text);
            if (English < 0 || English > 100)
            {
                lblMessage.Text = "Enter English Marks in 0 to 100 range";
                return;
            }
            if (English >= 40)
            {
                lblMessage.Text = "PASS";
                lblMessage.ForeColor = System.Drawing.Color.Green;
            }
            else
            {
                lblMessage.Text = "Fail";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }
            Math = Convert.ToInt32(TxtMath.Text);
            if (Math < 0 || Math > 100)
            {
                lblMessage.Text = "Enter Math Marks in 0 to 100 range";
                return;
            }
            if (Math >= 40)
            {
                lblMessage.Text = "PASS";
                lblMessage.ForeColor = System.Drawing.Color.Green;
            }
            else
            {
                lblMessage.Text = "Fail";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }
            Science = Convert.ToInt32(TxtScience.Text);
            if (Science < 0 || Science > 100)
            {
                lblMessage.Text = "Enter Science Marks in 0 to 100 range";
                return;
            }
            if (Science>= 40)
            {
                lblMessage.Text = "PASS";
                lblMessage.ForeColor = System.Drawing.Color.Green;
            }
            else
            {
                lblMessage.Text = "Fail";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }
            Social = Convert.ToInt32(TxtSocial.Text);
            if (Social < 0 || Social > 100)
            {
                lblMessage.Text = "Enter Social Marks in 0 to 100 range";
                return;
            }

            if (Social >= 40)
            {
                lblMessage.Text = "PASS";
                lblMessage.ForeColor = System.Drawing.Color.Green;
            }
            else
            {
                lblMessage.Text = "Fail";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            Total = Telugu + Hindi + English + Math + Science + Social;
            //if (Total <= 240)
            //{
            //    lblMessage.Text = "FAIL";
            //    lblMessage.ForeColor = System.Drawing.Color.Red;
            //}
            //else
            //{
            //    lblMessage.Text = "PASS";
            //    lblMessage.ForeColor = System.Drawing.Color.Green;
            //}
            lblTotal.Text=Total.ToString();
            Percentage = (Total / 600.0)*100;
            lblPercentage.Text= Percentage.ToString();
            // lblMessage.Text = "marks Obtained  " + Total.ToString();

            if (Percentage >= 90)
            {
                lblGrade.Text = "A";
            }
            else if (Percentage > 80 && Percentage <= 89)
            {
                lblGrade.Text = "B";
            }
            else if (Percentage > 70 && Percentage <= 79)
            {
                lblGrade.Text = "C";
            }
            else if (Percentage > 60 && Percentage <= 69)
            {
                lblGrade.Text = "D";
            }
            else
            {
               lblGrade.Text = "F";
            }
        }
    }
}