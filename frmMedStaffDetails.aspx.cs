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
    public partial class WebForm16 : System.Web.UI.Page
    {
        string strcon = ConfigurationManager.ConnectionStrings["myconstr"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
               
                GetGrid();

            }

        }

        private void GetGrid()
        {
            SqlConnection con = new SqlConnection(strcon);
            SqlCommand cmd = new SqlCommand("GetAllMedStaffDetails");
            cmd.Connection = con;
            cmd.CommandType = CommandType.StoredProcedure;


            try
            {
                con.Open();
                SqlDataReader rdr = cmd.ExecuteReader();
                if (rdr.HasRows)
                {
                    // rdr.Read();
                    GridViewMS.DataSource = rdr;
                    GridViewMS.DataBind();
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
        protected void btnSubmit_Click(object sender, EventArgs e)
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
            SqlCommand cmd = new SqlCommand("IUDMedStaffDetails");
            cmd.Connection = con;
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.CommandText = "IUDMedStaffDetails";
            cmd.Parameters.AddWithValue("@Actiontmp", "ADD");
            cmd.Parameters.AddWithValue("@StaffIDtmp", txtStaffID.Text.Trim());
            cmd.Parameters.AddWithValue("@StaffNametmp", txtStaffName.Text.Trim());
            cmd.Parameters.AddWithValue("@Phonetmp", txtPhone.Text.Trim());
            cmd.Parameters.AddWithValue("@Emailtmp", txtEmail.Text.Trim());
            cmd.Parameters.AddWithValue("@Gendertmp", rbMale.Checked ? "Male" : "Female");
            cmd.Parameters.AddWithValue("@Addresstmp", txtAddress.Text.Trim());
            cmd.Parameters.AddWithValue("@Statetmp", txtState.Text.Trim());
            cmd.Parameters.AddWithValue("@Nationalitytmp", txtNationality.Text.Trim());
            cmd.Parameters.AddWithValue("@Pincodetmp", txtPincode.Text.Trim());
            cmd.Parameters.AddWithValue("@DOBtmp", txtDOB.Text.Trim());
            cmd.Parameters.AddWithValue("@DOJtmp", txtDOJ.Text.Trim());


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

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection(strcon);
            SqlCommand cmd = new SqlCommand("IUDMedStaffDetails", con);
            //cmd.Connection = con;
            cmd.CommandType = CommandType.StoredProcedure;
            //cmd.CommandText = "UpdateApplication";
            cmd.Parameters.AddWithValue("@Actiontmp", "UPDATE");
            cmd.Parameters.AddWithValue("@StaffIDtmp", txtStaffID.Text.Trim());
            cmd.Parameters.AddWithValue("@StaffNametmp", txtStaffName.Text.Trim());
            cmd.Parameters.AddWithValue("@Phonetmp", txtPhone.Text.Trim());
            cmd.Parameters.AddWithValue("@Emailtmp", txtEmail.Text.Trim());
            cmd.Parameters.AddWithValue("@Gendertmp", rbMale.Checked ? "Male" : "Female");
            cmd.Parameters.AddWithValue("@Addresstmp", txtAddress.Text.Trim());
            cmd.Parameters.AddWithValue("@Statetmp", txtState.Text.Trim());
            cmd.Parameters.AddWithValue("@Nationalitytmp", txtNationality.Text.Trim());
            cmd.Parameters.AddWithValue("@Pincodetmp", txtPincode.Text.Trim());
            cmd.Parameters.AddWithValue("@DOBtmp", txtDOB.Text.Trim());
            cmd.Parameters.AddWithValue("@DOJtmp", txtDOJ.Text.Trim());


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

        protected void btnGet_Click(object sender, EventArgs e)
        {

            string str = txtStaffID.Text.Trim();
            if (str == null || str == "")
            {
                lblMessage.Text = "Enter valid Staff ID";
                return;
            }


            SqlConnection con = new SqlConnection(strcon);
            SqlCommand cmd = new SqlCommand("GetMedStaffDetails");
            cmd.Connection = con;
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@StaffIDtmp", txtStaffID.Text.Trim());

            try
            {
                con.Open();
                SqlDataReader rdr = cmd.ExecuteReader();
                if (rdr.HasRows)
                {
                    rdr.Read();
                    txtStaffName.Text = rdr["StaffName"].ToString();
                    txtPhone.Text = rdr["Phone"].ToString();
                    txtEmail.Text = rdr["Email"].ToString();
                    txtAddress.Text = rdr["Address"].ToString();
                    txtState.Text = rdr["State"].ToString();
                    txtNationality.Text = rdr["Nationality"].ToString();
                    txtPincode.Text = rdr["Pincode"].ToString();
                    txtDOB.Text = Convert.ToDateTime(rdr["DOB"].ToString()).ToString("yyyy-MM-dd"); 
                    txtDOJ.Text = Convert.ToDateTime(rdr["DOJ"].ToString()).ToString("yyyy-MM-dd"); ;
                    if (rdr["Gender"].ToString().ToUpper() == "MALE")
                    {
                        rbMale.Checked = true;
                    }
                    else
                    {
                        rbFemale.Checked = true;
                    }
                 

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

        protected void btnDelete_Click(object sender, EventArgs e)
        {

            SqlConnection con = new SqlConnection(strcon);
            SqlCommand cmd = new SqlCommand("IUDMedStaffDetails", con);

            cmd.CommandType = CommandType.StoredProcedure;

            cmd.Parameters.AddWithValue("@Actiontmp", "DELETE");
            cmd.Parameters.AddWithValue("@StaffIDtmp", txtStaffID.Text.Trim());
            cmd.Parameters.AddWithValue("@StaffNametmp", txtStaffName.Text.Trim());
            cmd.Parameters.AddWithValue("@Phonetmp", txtPhone.Text.Trim());
            cmd.Parameters.AddWithValue("@Emailtmp", txtEmail.Text.Trim());
            cmd.Parameters.AddWithValue("@Gendertmp", rbMale.Checked ? "Male" : "Female");
            cmd.Parameters.AddWithValue("@Addresstmp", txtAddress.Text.Trim());
            cmd.Parameters.AddWithValue("@Statetmp", txtState.Text.Trim());
            cmd.Parameters.AddWithValue("@Nationalitytmp", txtNationality.Text.Trim());
            cmd.Parameters.AddWithValue("@Pincodetmp", txtPincode.Text.Trim());
            cmd.Parameters.AddWithValue("@DOBtmp", txtDOB.Text.Trim());
            cmd.Parameters.AddWithValue("@DOJtmp", txtDOJ.Text.Trim());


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
            txtStaffID.Text = "";
            txtStaffName.Text = "";
            txtPhone.Text = "";
            txtEmail.Text = "";
            txtAddress.Text = "";
            txtState.Text = "";
            txtNationality.Text = "";
            txtPincode.Text = "";
            txtDOB.Text = "";
            txtDOJ.Text = "";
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

        protected void btnGetAll_Click(object sender, EventArgs e)
        {
            GetGrid();

        }
    }
}