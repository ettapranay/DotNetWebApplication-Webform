using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;
using System.Globalization;
namespace MyWebApp1
{
    public partial class frmMedRegistrationPage : System.Web.UI.Page
    {
        string strcon = ConfigurationManager.ConnectionStrings["myconstr"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {

            TextInfo ti = CultureInfo.CurrentCulture.TextInfo;
            txtCustomerName.Text = ti.ToTitleCase(txtCustomerName.Text.ToLower());

            char[] nme = { ' ', ',', '.', '!' };
            string[] Customernames = txtCustomerName.Text.Split(nme, StringSplitOptions.RemoveEmptyEntries);
            txtCustomerName.Text = " ";
            foreach (string name in Customernames)
            {
                txtCustomerName.Text += name + " ";
            }
            txtCustomerName.Text = txtCustomerName.Text.Trim();

            TextInfo til = CultureInfo.CurrentCulture.TextInfo;
           txtDoctorName.Text = ti.ToTitleCase(txtDoctorName.Text.ToLower());

            char[] dname = { ' ', ',', '.', '!' };
            string[] doctornames = txtDoctorName.Text.Split(dname, StringSplitOptions.RemoveEmptyEntries);
            txtDoctorName.Text = " ";
            foreach (string name in doctornames)
            {
                txtDoctorName.Text += name + " ";
            }
            txtDoctorName.Text = txtDoctorName.Text.Trim();


            TextInfo ad1 = CultureInfo.CurrentCulture.TextInfo;

            txtAddress.Text = ad1.ToTitleCase(txtAddress.Text.ToLower());

            char[] add1 = { ' ', '!' };
            string[] address1 = txtAddress.Text.Split(add1, StringSplitOptions.RemoveEmptyEntries);
            txtAddress.Text = " ";
            foreach (string addr1 in address1)
            {
                txtAddress.Text += addr1 + " ";
            }
            txtAddress.Text = txtAddress.Text.Trim();


            if (rbFemale.Checked == false && rbMale.Checked == false)
            {
                lblGender.Text = "Select the Gender";
                return;
            }
            else
            {
                lblGender.Text = "";
            }
            if(txtPassword.Text!=txtConfirmPassword.Text)
            {
                lblMessage.Text = "Password and Confirm Password Should be Same";
                return;
            }
            SqlConnection con = new SqlConnection(strcon);
            SqlCommand cmd = new SqlCommand("IUDMedCustomerDetails");
            cmd.Connection = con;
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.CommandText = "IUDMedCustomerDetails";
            cmd.Parameters.AddWithValue("@Actiontmp", "ADD");
            cmd.Parameters.AddWithValue("@CustomerIDtmp", txtRegisterID.Text.Trim());
            cmd.Parameters.AddWithValue("@CustomerNametmp", txtCustomerName.Text.Trim());
            cmd.Parameters.AddWithValue("@DoctorsNametmp", txtDoctorName.Text.Trim());
            cmd.Parameters.AddWithValue("@Agetmp", txtAge.Text.Trim());
            cmd.Parameters.AddWithValue("@Gendertmp", rbMale.Checked ? "Male" : "Female");
            cmd.Parameters.AddWithValue("@Phonetmp", txtPhone.Text.Trim());
            cmd.Parameters.AddWithValue("@Emailtmp", txtEmail.Text.Trim());
            cmd.Parameters.AddWithValue("@Passwordtmp", txtPassword.Text.Trim());
            cmd.Parameters.AddWithValue("@ConfirmPasswordtmp", txtConfirmPassword.Text.Trim());
            cmd.Parameters.AddWithValue("@Addresstmp", txtAddress.Text.Trim());
            cmd.Parameters.AddWithValue("@Pincodetmp", txtPincode.Text.Trim());
            
            try
            {
                con.Open();
                cmd.ExecuteNonQuery();
               // con.Close();
                lblMessage.Text = "Data Inserted!";
            }
            catch (Exception ex)
            {
                lblMessage.Text = "error in the page.";
                lblMessage.Text = "error " + ex.Message;
                //con.close();
            }
            finally
            {
                if (con.State == ConnectionState.Open)
                {
                    con.Close();
                }
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            Response.Redirect("frmMedLoginpage.aspx");
        }
    }
}