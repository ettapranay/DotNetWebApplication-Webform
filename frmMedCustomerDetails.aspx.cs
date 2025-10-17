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
    public partial class WebForm17 : System.Web.UI.Page
    {
        string strcon = ConfigurationManager.ConnectionStrings["myconstr"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnGet_Click(object sender, EventArgs e)
        {
            if (rbFemale.Checked == false && rbMale.Checked == false)
            {
                lblGender.Text = "Select the Gender";
                return;
            }
            else
            {
                lblGender.Text = "";
            }
            string str = txtCustomerID.Text.Trim();
            if (str == null || str == "")
            {
                lblMessage.Text = "Enter valid Customer ID";
                return;
            }


            SqlConnection con = new SqlConnection(strcon);
            SqlCommand cmd = new SqlCommand("GetMedCustomerDetails");
            cmd.Connection = con;
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@CustomerIDtmp", txtCustomerID.Text.Trim());

            try
            {
                con.Open();
                SqlDataReader rdr = cmd.ExecuteReader();
                if (rdr.HasRows)
                {
                    rdr.Read();
                   txtCustomerName.Text = rdr["CustomerName"].ToString();
                    txtDoctorName.Text = rdr["DoctorsName"].ToString();
                    txtAge.Text = rdr["Age"].ToString();
                    txtPhone.Text = rdr["Phone"].ToString();
                    txtEmail.Text = rdr["Email"].ToString();
                    txtPassword.Text = rdr["Password"].ToString();
                    txtConfirmPassword.Text = rdr["ConfirmPassword"].ToString();
                    if (rdr["Gender"].ToString().ToUpper() == "MALE")
                    {
                        rbMale.Checked = true;
                    }
                    else
                    {
                        rbFemale.Checked = true;
                    }
                    txtPincode.Text = rdr["Pincode"].ToString();
                    txtAddress.Text = rdr["Address"].ToString();

                    lblMessage.Text = "Success! Data Found";

                }
                else
                {
                    lblMessage.Text = "Data Not Found";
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

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            if (rbFemale.Checked == false && rbMale.Checked == false)
            {
                lblGender.Text = "Select the Gender";
                return;
            }
            else
            {
                lblGender.Text = "";
            }
            SqlConnection con = new SqlConnection(strcon);
            SqlCommand cmd = new SqlCommand("IUDMedCustomerDetails", con);
            //cmd.Connection = con;
            cmd.CommandType = CommandType.StoredProcedure;
            //cmd.CommandText = "UpdateApplication";
            cmd.Parameters.AddWithValue("@Actiontmp", "UPDATE");
            cmd.Parameters.AddWithValue("@CustomerIDtmp", txtCustomerID.Text.Trim());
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
                int row = cmd.ExecuteNonQuery();
                // con.Close();
                lblMessage.Text = "UPDATED SUCESSFULLY";
                lblMessage.ForeColor = System.Drawing.Color.CadetBlue;
            }
            catch (Exception ex)
            {
                lblMessage.Text = "ErrorInPage";
                lblMessage.Text = "Error" + ex.Message;
            }
            finally
            {
                if (con.State == ConnectionState.Open)
                {
                    con.Close();
                }
            }
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            if (rbFemale.Checked == false && rbMale.Checked == false)
            {
                lblGender.Text = "Select the Gender";
                return;
            }
            else
            {
                lblGender.Text = "";
            }

            SqlConnection con = new SqlConnection(strcon);
            SqlCommand cmd = new SqlCommand("IUDMedCustomerDetails", con);

            cmd.CommandType = CommandType.StoredProcedure;

            cmd.Parameters.AddWithValue("@Actiontmp", "DELETE");
            cmd.Parameters.AddWithValue("@CustomerIDtmp", txtCustomerID.Text.Trim());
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
                SqlDataReader rdr = cmd.ExecuteReader();
                lblMessage.Text = "DELETED SUCESSFULLY";
                lblMessage.ForeColor = System.Drawing.Color.Red;

            }

            catch (Exception ex)
            {
                lblMessage.Text = "ErrorInPage";
                lblMessage.Text = "Error" + ex.Message;
            }
            finally
            {
                if (con.State == ConnectionState.Open)
                {
                    con.Close();
                }
            }
        }

        protected void Clear_Click(object sender, EventArgs e)
        {
            txtCustomerID.Text = "";
            txtCustomerName.Text = "";
            txtDoctorName.Text = "";
            txtAge.Text = "";
            txtPhone.Text = "";
            txtEmail.Text = "";
            txtAddress.Text = "";
            txtPincode.Text = "";
            if (rbMale.Checked == true)
            {
                rbMale.Checked = false;
            }
             if (rbFemale.Checked == true)
            {
                rbFemale.Checked = false;
            }
            lblMessage.Text = "";
        }
    }
}