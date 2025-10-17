using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace MyWebApp1
{
    public partial class WebForm15 : System.Web.UI.Page
    {
        string strcon = ConfigurationManager.ConnectionStrings["myconstr"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection(strcon);
            SqlCommand cmd = new SqlCommand("InsertMedicineType");
            cmd.Connection = con;
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.CommandText = "InsertMedicineType";
            cmd.Parameters.AddWithValue("@MedicineTypeCodetmp", txtMedicineCode.Text.Trim());
            cmd.Parameters.AddWithValue("@MedicineTypetmp", txtMedicineType.Text.Trim());
            cmd.Parameters.AddWithValue("@Datetmp", txtDate.Text.Trim());
            try
            {
                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
                lblMessage.Text = "Done!";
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
            SqlConnection con = new SqlConnection(strcon);
            SqlCommand cmd = new SqlCommand("GetMedicineType");
            cmd.Connection = con;
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@MedicineTypeCodetmp", txtMedicineCode.Text.Trim());
            try
            {
                con.Open();
                SqlDataReader rdr = cmd.ExecuteReader();
                if (rdr.HasRows)
                {
                    rdr.Read();
                    txtMedicineType.Text = rdr["MedicineType"].ToString();
                    txtDate.Text = Convert.ToDateTime(rdr["Date"].ToString()).ToString("yyyy-MM-dd");
                    lblMessage.Text = "success! data Found";

                }
                else
                {
                    lblMessage.Text = "Data Not Found";
                }

            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error in getting data." + ex.Message;
                con.Close();
            }
            finally
            {
                if (con.State == ConnectionState.Open)
                {
                    con.Close();
                }
            }
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            txtMedicineCode.Text = "";
            txtMedicineType.Text = "";
            txtDate.Text = "";
            lblMessage.Text = "";
        }
    }
}