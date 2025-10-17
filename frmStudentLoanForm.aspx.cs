using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class frmStudentLoanForm : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void brnSubmit_Click(object sender, EventArgs e)
        {
            TextInfo ti = CultureInfo.CurrentCulture.TextInfo;

            txtName.Text = ti.ToTitleCase(txtName.Text.ToLower());

            char[] nm = { ' ', ',', '.', '!' };
            string[] names = txtName.Text.Split(nm, StringSplitOptions.RemoveEmptyEntries);
            txtName.Text = " ";
            foreach (string name in names)
            {
                txtName.Text += name + " ";
            }
            txtName.Text = txtName.Text.Trim();


            if(rdbOwned.Checked==false && rdbRented.Checked==false)
            {
                lblProperty.Text = "Select the Property Ownership";
            }
            else
            {
                lblProperty.Text = "";
            }

            if (rdbPermanent.Checked == false && rdbContract.Checked == false && rdbTemporary.Checked == false && rdbSelfEmployed.Checked == false)
            {
                lblemployment.Text = "Select the Type of Employment";
            }
            else
            {
                lblemployment.Text = "";
            }

            if(rdbMarried.Checked==false&&rdbwidowed.Checked==false&&rdbDivorced.Checked==false&&rdbSingle.Checked==false)
            {
                lblmarital.Text = "Select the Marital Status";
            }
            else
            {
                lblmarital.Text = "";
            }

            if(rdbFemale.Checked==false&&rdbMale.Checked==false)
            {
                lblgender.Text = "Select the Gender";
            }
            else
            {
                lblgender.Text = "";
            }

            if(ddlcaste.SelectedIndex==0) 
            {
                lblcaste.Text = "Select caste";
            }
            else
            {
                lblcaste.Text = "";
            }
        }
    }
}