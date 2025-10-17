using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class WebForm8 : System.Web.UI.Page
    {
        string strcon = ConfigurationManager.ConnectionStrings["myconstr"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection(strcon);
            SqlCommand cmd = new SqlCommand("InsertSchoolClass");
            cmd.Connection = con;
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.CommandText = "InsertSchoolClass";
            cmd.Parameters.AddWithValue("@Codetmp", txtCode.Text.Trim());
            cmd.Parameters.AddWithValue("@StandardNametmp", txtName.Text.Trim());
            cmd.Parameters.AddWithValue("@DateAddedtmp", txtDate.Text.Trim());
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
            SqlCommand cmd = new SqlCommand("GetSchoolClass", con);
            cmd.Connection = con;
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Codetmp", txtCode.Text.Trim());
            try
            {
                con.Open();
                SqlDataReader rdr = cmd.ExecuteReader();
                if (rdr.HasRows)
                {
                    rdr.Read();
                    txtName.Text = rdr["StandardName"].ToString();
                    txtDate.Text = Convert.ToDateTime(rdr["DateAdded"].ToString()).ToString("yyyy-MM-dd");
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