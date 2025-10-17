using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Net.NetworkInformation;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class WebForm18 : System.Web.UI.Page
    {
        string strcon = ConfigurationManager.ConnectionStrings["myconstr"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {

        }



        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection(strcon);
            SqlCommand cmd = new SqlCommand("IUDMedicineDelivary");
            cmd.Connection = con;
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.CommandText = "IUDMedicineDelivary";
            cmd.Parameters.AddWithValue("@Actiontmp", "ADD");
            cmd.Parameters.AddWithValue("@MedicineOrderIDtmp", txtMedicineOrderID.Text.Trim());
            cmd.Parameters.AddWithValue("@DelivaryAgentNametmp", txtDelivaryAgentName.Text.Trim());
            cmd.Parameters.AddWithValue("@CustomerNametmp", txtCustomerName.Text.Trim());
            cmd.Parameters.AddWithValue("@Phonetmp", txtPhone.Text.Trim());
            cmd.Parameters.AddWithValue("@Emailtmp", txtEmail.Text.Trim());
            cmd.Parameters.AddWithValue("@Addresstmp", txtAddress.Text.Trim());
            cmd.Parameters.AddWithValue("@MedicineNametmp", txtMedicine.Text.Trim());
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
            string str = txtMedicineOrderID.Text.Trim();
            if (str == null || str == "")
            {
                lblMessage.Text = "Enter valid Medicine Order ID";
                return;
            }


            SqlConnection con = new SqlConnection(strcon);
            SqlCommand cmd = new SqlCommand("GetMedicineDelivary");
            cmd.Connection = con;
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@MedicineOrderIDtmp", txtMedicineOrderID.Text.Trim());

            try
            {
                con.Open();
                SqlDataReader rdr = cmd.ExecuteReader();
                if (rdr.HasRows)
                {
                    rdr.Read();
                    txtDelivaryAgentName.Text = rdr["DelivaryAgentName"].ToString();
                    txtCustomerName.Text = rdr["CustomerName"].ToString();
                    txtPhone.Text = rdr["Phone"].ToString();
                    txtEmail.Text = rdr["Email"].ToString();
                    txtAddress.Text = rdr["Address"].ToString();
                    txtMedicine.Text = rdr["MedicineName"].ToString();
                    txtPrice.Text = rdr["Price"].ToString();
                    txtPincode.Text = rdr["Pincode"].ToString();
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
            SqlCommand cmd = new SqlCommand("IUDMedicineDelivary", con);
            //cmd.Connection = con;
            cmd.CommandType = CommandType.StoredProcedure;
            //cmd.CommandText = "UpdateApplication";
            cmd.Parameters.AddWithValue("@Actiontmp", "UPDATE");
            cmd.Parameters.AddWithValue("@MedicineOrderIDtmp", txtMedicineOrderID.Text.Trim());
            cmd.Parameters.AddWithValue("@DelivaryAgentNametmp", txtDelivaryAgentName.Text.Trim());
            cmd.Parameters.AddWithValue("@CustomerNametmp", txtCustomerName.Text.Trim());
            cmd.Parameters.AddWithValue("@Phonetmp", txtPhone.Text.Trim());
            cmd.Parameters.AddWithValue("@Emailtmp", txtEmail.Text.Trim());
            cmd.Parameters.AddWithValue("@Addresstmp", txtAddress.Text.Trim());
            cmd.Parameters.AddWithValue("@MedicineNametmp", txtMedicine.Text.Trim());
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
            SqlCommand cmd = new SqlCommand("IUDMedicineDelivary", con);

            cmd.CommandType = CommandType.StoredProcedure;

            cmd.Parameters.AddWithValue("@Actiontmp", "DELETE");
            cmd.Parameters.AddWithValue("@MedicineOrderIDtmp", txtMedicineOrderID.Text.Trim());
            cmd.Parameters.AddWithValue("@DelivaryAgentNametmp", txtDelivaryAgentName.Text.Trim());
            cmd.Parameters.AddWithValue("@CustomerNametmp", txtCustomerName.Text.Trim());
            cmd.Parameters.AddWithValue("@Phonetmp", txtPhone.Text.Trim());
            cmd.Parameters.AddWithValue("@Emailtmp", txtEmail.Text.Trim());
            cmd.Parameters.AddWithValue("@Addresstmp", txtAddress.Text.Trim());
            cmd.Parameters.AddWithValue("@MedicineNametmp", txtMedicine.Text.Trim());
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
            txtMedicineOrderID.Text = "";
            txtCustomerName.Text = "";
            txtPhone.Text = "";
            txtEmail.Text = "";
            txtAddress.Text = "";
            txtDelivaryAgentName.Text = "";
            txtMedicine.Text = "";
            txtPincode.Text = "";
            txtPrice.Text = "";

            lblMessage.Text = "";
        }
    }
}