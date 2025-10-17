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
    public partial class WebForm19 : System.Web.UI.Page
    {
        string strcon = ConfigurationManager.ConnectionStrings["myconstr"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection(strcon);
            SqlCommand cmd = new SqlCommand("IUDMedicineSale");
            cmd.Connection = con;
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.CommandText = "IUDMedicineSale";
            cmd.Parameters.AddWithValue("@Actiontmp", "ADD");
            cmd.Parameters.AddWithValue("@MedicineSaleIDtmp", txtMedicineSaleID.Text.Trim());
            cmd.Parameters.AddWithValue("@DoctorsNametmp",txtDoctorName.Text.Trim());
            cmd.Parameters.AddWithValue("@CustomerNametmp", txtCustomerName.Text.Trim());
            cmd.Parameters.AddWithValue("@Phonetmp", txtPhone.Text.Trim());
            cmd.Parameters.AddWithValue("@Emailtmp", txtEmail.Text.Trim());
            cmd.Parameters.AddWithValue("@Addresstmp", txtAddress.Text.Trim());
            cmd.Parameters.AddWithValue("@MedicineNametmp", txtMedicine.Text.Trim());
            cmd.Parameters.AddWithValue("@PaymentTypetmp", ddlPaymentType.SelectedValue);
            cmd.Parameters.AddWithValue("@Pricetmp", txtPrice.Text.Trim());
            cmd.Parameters.AddWithValue("@Pincodetmp", txtPincode.Text.Trim());



            try
            {
                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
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

        protected void btnGet_Click(object sender, EventArgs e)
        {
            string str = txtMedicineSaleID.Text.Trim();
            if (str == null || str == "")
            {
                lblMessage.Text = "Enter valid Medicine Sale ID";
                return;
            }


            SqlConnection con = new SqlConnection(strcon);
            SqlCommand cmd = new SqlCommand("GetMedicineSale");
            cmd.Connection = con;
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@MedicineSaleIDtmp", txtMedicineSaleID.Text.Trim());

            try
            {
                con.Open();
                SqlDataReader rdr = cmd.ExecuteReader();
                if (rdr.HasRows)
                {
                    rdr.Read();
                    txtDoctorName.Text = rdr["DoctorsName"].ToString();
                    txtCustomerName.Text = rdr["CustomerName"].ToString();
                    txtPhone.Text = rdr["Phone"].ToString();
                    txtEmail.Text = rdr["Email"].ToString();
                    txtAddress.Text = rdr["Address"].ToString();
                    txtMedicine.Text = rdr["MedicineName"].ToString();
                    txtPrice.Text = rdr["Price"].ToString();
                    txtPincode.Text = rdr["Pincode"].ToString();
                   ddlPaymentType.SelectedIndex = ddlPaymentType.Items.IndexOf(new ListItem(rdr["PaymentType"].ToString()));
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
            SqlConnection con = new SqlConnection(strcon);
            SqlCommand cmd = new SqlCommand("IUDMedicineSale", con);
            //cmd.Connection = con;
            cmd.CommandType = CommandType.StoredProcedure;
            //cmd.CommandText = "UpdateApplication";
            cmd.Parameters.AddWithValue("@Actiontmp", "UPDATE");
            cmd.Parameters.AddWithValue("@MedicineSaleIDtmp", txtMedicineSaleID.Text.Trim());
            cmd.Parameters.AddWithValue("@DoctorsNametmp", txtDoctorName.Text.Trim());
            cmd.Parameters.AddWithValue("@CustomerNametmp", txtCustomerName.Text.Trim());
            cmd.Parameters.AddWithValue("@Phonetmp", txtPhone.Text.Trim());
            cmd.Parameters.AddWithValue("@Emailtmp", txtEmail.Text.Trim());
            cmd.Parameters.AddWithValue("@Addresstmp", txtAddress.Text.Trim());
            cmd.Parameters.AddWithValue("@MedicineNametmp", txtMedicine.Text.Trim());
            cmd.Parameters.AddWithValue("@PaymentTypetmp", ddlPaymentType.SelectedValue);
            cmd.Parameters.AddWithValue("@Pricetmp", txtPrice.Text.Trim());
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
            SqlConnection con = new SqlConnection(strcon);
            SqlCommand cmd = new SqlCommand("IUDMedicineSale", con);

            cmd.CommandType = CommandType.StoredProcedure;

            cmd.Parameters.AddWithValue("@Actiontmp", "DELETE");
            cmd.Parameters.AddWithValue("@MedicineSaleIDtmp", txtMedicineSaleID.Text.Trim());
            cmd.Parameters.AddWithValue("@DoctorsNametmp", txtDoctorName.Text.Trim());
            cmd.Parameters.AddWithValue("@CustomerNametmp", txtCustomerName.Text.Trim());
            cmd.Parameters.AddWithValue("@Phonetmp", txtPhone.Text.Trim());
            cmd.Parameters.AddWithValue("@Emailtmp", txtEmail.Text.Trim());
            cmd.Parameters.AddWithValue("@Addresstmp", txtAddress.Text.Trim());
            cmd.Parameters.AddWithValue("@MedicineNametmp", txtMedicine.Text.Trim());
            cmd.Parameters.AddWithValue("@PaymentTypetmp", ddlPaymentType.SelectedValue);
            cmd.Parameters.AddWithValue("@Pricetmp", txtPrice.Text.Trim());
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
            txtMedicineSaleID.Text = "";
            txtCustomerName.Text = "";
            txtPhone.Text = "";
            txtEmail.Text = "";
            txtAddress.Text = "";
            txtDoctorName.Text = "";
            txtMedicine.Text = "";
            txtPincode.Text = "";
            txtPrice.Text = "";
            if (ddlPaymentType.Items.Count > 1)
            {
                ddlPaymentType.SelectedIndex = 0;
            }
            
            lblMessage.Text = "";
        }
    }
}