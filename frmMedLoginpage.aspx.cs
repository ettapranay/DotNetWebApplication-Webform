using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

namespace MyWebApp1
{
    public partial class frmMedLoginpage : System.Web.UI.Page
    {
        string strcon = ConfigurationManager.ConnectionStrings["myconstr"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            Response.Redirect("frmMedRegistrationPage.aspx");
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string str = txtEmail.Text.Trim();
            if (str == null || str == "")
            {
                lblMessage.Text = "Enter valid Email ID";
                return;
            }
            string str1 = txtPassword.Text.Trim();
            if (str1 == null || str1 == "")
            {
                lblMessage.Text = "Enter valid Password ID ";
                return;
            }


            SqlConnection con = new SqlConnection(strcon);
            SqlCommand cmd = new SqlCommand("GetMedLoginCustomerDetails");
            cmd.Connection = con;
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Emailtmp", txtEmail.Text.Trim());

            try
            {
                con.Open();
                SqlDataReader rdr = cmd.ExecuteReader();
                if (rdr.HasRows)
                {
                    rdr.Read();
                    if (txtPassword.Text.Trim().ToUpper() == rdr["Password"].ToString().Trim().ToUpper())
                    {
                        Response.Redirect("frmMedicineHomePage.aspx");
                        lblMessage.Text = "login Successful";
                    }
                    else
                    {
                        lblMessage.Text = "Invalid Password";

                    }



                }
                else
                {
                    lblMessage.Text = "check Your Emailid";

                }


            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error in getting data." + ex.Message;
            }
            finally
            {
                if (con.State == ConnectionState.Open)
                {
                    con.Close();
                }
            }
            
        }
    }
}