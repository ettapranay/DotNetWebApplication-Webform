using iText.Kernel.Font;
using iText.Kernel.Geom;
using iText.Kernel.Pdf;
using iText.Kernel.Pdf.Canvas;
using iText.Layout;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Net.NetworkInformation;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class WebForm13 : System.Web.UI.Page
    {
        string strcon = ConfigurationManager.ConnectionStrings["myconstr"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                GetMedicineTypeData();
                GetGrid();

            }
        }
        private void GetGrid()
        {
            SqlConnection con = new SqlConnection(strcon);
            SqlCommand cmd = new SqlCommand("GetAllMedicineDetails");
            cmd.Connection = con;
            cmd.CommandType = CommandType.StoredProcedure;


            try
            {
                con.Open();
                SqlDataReader rdr = cmd.ExecuteReader();
                if (rdr.HasRows)
                {
                   // rdr.Read();
                    GridView1.DataSource = rdr;
                    GridView1.DataBind();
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

        private void GetMedicineTypeData()
        {
            SqlConnection con = new SqlConnection(strcon);
            SqlCommand cmd = new SqlCommand("GetMedicineTypeList", con);
            cmd.CommandType = CommandType.StoredProcedure;
            try
            {
                con.Open();
                SqlDataReader rdr = cmd.ExecuteReader();
                if (rdr.HasRows)
                {
                    while (rdr.Read())
                    {
                        //ddlClass.Items.Clear();
                        ddlMedicineType.Items.Add(new ListItem(rdr["MedicineType"].ToString(), rdr["MedicineTypeCode"].ToString()));
                    }
                    if (ddlMedicineType.Items.Count > 1)
                    {
                        ddlMedicineType.Items.Insert(0, new ListItem("--Select--"));
                    }
                    if (ddlMedicineType.Items.Count >= 1)
                    {
                        ddlMedicineType.SelectedIndex = 0;
                    }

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

            SqlConnection con = new SqlConnection(strcon);
            SqlCommand cmd = new SqlCommand("IUDMedicineDetails");
            cmd.Connection = con;
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.CommandText = "IUDMedicineDetails";
            cmd.Parameters.AddWithValue("@Actiontmp", "ADD");
            cmd.Parameters.AddWithValue("@MedicineIDtmp", txtmedicineID.Text.Trim());
            cmd.Parameters.AddWithValue("@MedicineNametmp", txtMedicineName.Text.Trim());
            cmd.Parameters.AddWithValue("@Manufacturetmp", txtManufacture.Text.Trim());
            cmd.Parameters.AddWithValue("@Pricetmp", txtPrice.Text.Trim());
            cmd.Parameters.AddWithValue("@MedicineTypetmp", ddlMedicineType.SelectedValue);
            cmd.Parameters.AddWithValue("@ManufactureDatetmp", txtManufactureDate.Text.Trim());
            cmd.Parameters.AddWithValue("@ExpiredDatetmp", txtExpiredDate.Text.Trim());
            cmd.Parameters.AddWithValue("@Sheetstmp", txtNoOfSheets.Text.Trim());


            try
            {
                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
                lblMessage.Text = "Data Inserted!";
                GetGrid();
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
            string str = txtmedicineID.Text.Trim();
            if (str == null || str == "")
            {
                lblMessage.Text = "Enter valid Medicine ID";
                return;
            }


            SqlConnection con = new SqlConnection(strcon);
            SqlCommand cmd = new SqlCommand("GetMedicineDetails");
            cmd.Connection = con;
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@MedicineIDtmp", txtmedicineID.Text.Trim());

            try
            {
                con.Open();
                SqlDataReader rdr = cmd.ExecuteReader();
                if (rdr.HasRows)
                {
                    rdr.Read();
                    txtMedicineName.Text = rdr["MedicineName"].ToString();
                    txtManufacture.Text = rdr["Manufacture"].ToString();

                    txtPrice.Text = rdr["Price"].ToString();
                    ddlMedicineType.SelectedIndex = ddlMedicineType.Items.IndexOf(new ListItem(rdr["MedicineType"].ToString()));
                    txtManufactureDate.Text = Convert.ToDateTime(rdr["ManufactureDate"].ToString()).ToString("yyyy-MM-dd");
                    txtExpiredDate.Text = Convert.ToDateTime(rdr["ExpiredDate"].ToString()).ToString("yyyy-MM-dd");
                    txtNoOfSheets.Text = rdr["Sheets"].ToString();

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
            SqlCommand cmd = new SqlCommand("IUDMedicineDetails", con);
            //cmd.Connection = con;
            cmd.CommandType = CommandType.StoredProcedure;
            //cmd.CommandText = "UpdateApplication";
            cmd.Parameters.AddWithValue("@Actiontmp", "UPDATE");
            cmd.Parameters.AddWithValue("@MedicineIDtmp", txtmedicineID.Text.Trim());
            cmd.Parameters.AddWithValue("@MedicineNametmp", txtMedicineName.Text.Trim());
            cmd.Parameters.AddWithValue("@Manufacturetmp", txtManufacture.Text.Trim());
            cmd.Parameters.AddWithValue("@Pricetmp", txtPrice.Text.Trim());
            cmd.Parameters.AddWithValue("@MedicineTypetmp", ddlMedicineType.SelectedValue);
            cmd.Parameters.AddWithValue("@ManufactureDatetmp", txtManufactureDate.Text.Trim());
            cmd.Parameters.AddWithValue("@ExpiredDatetmp", txtExpiredDate.Text.Trim());
            cmd.Parameters.AddWithValue("@Sheetstmp", txtNoOfSheets.Text.Trim());


            try
            {
                con.Open();
                int row = cmd.ExecuteNonQuery();
                // con.Close();
                lblMessage.Text = "UPDATED SUCESSFULLY";
                lblMessage.ForeColor = System.Drawing.Color.CadetBlue;
                GetGrid();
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
            string str = txtmedicineID.Text.Trim();
            if (str == null || str == "")
            {
                lblMessage.Text = "Enter valid Medicine ID";
                return;
            }

            SqlConnection con = new SqlConnection(strcon);
            SqlCommand cmd = new SqlCommand("IUDMedicineDetails", con);

            cmd.CommandType = CommandType.StoredProcedure;

            cmd.Parameters.AddWithValue("@Actiontmp", "DELETE");
            cmd.Parameters.AddWithValue("@MedicineIDtmp", txtmedicineID.Text.Trim());
            cmd.Parameters.AddWithValue("@MedicineNametmp", txtMedicineName.Text.Trim());
            cmd.Parameters.AddWithValue("@Manufacturetmp", txtManufacture.Text.Trim());
            cmd.Parameters.AddWithValue("@Pricetmp", txtPrice.Text.Trim());
            cmd.Parameters.AddWithValue("@MedicineTypetmp", ddlMedicineType.SelectedValue);
            cmd.Parameters.AddWithValue("@ManufactureDatetmp", txtManufactureDate.Text.Trim());
            cmd.Parameters.AddWithValue("@ExpiredDatetmp", txtExpiredDate.Text.Trim());
            cmd.Parameters.AddWithValue("@Sheetstmp", txtNoOfSheets.Text.Trim());

            try
            {
                con.Open();
                SqlDataReader rdr = cmd.ExecuteReader();
                lblMessage.Text = "DELETED SUCESSFULLY";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                GetGrid();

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

        protected void btnClear_Click(object sender, EventArgs e)
        {
            txtmedicineID.Text = "";
            txtMedicineName.Text = "";
            txtManufacture.Text = "";
            txtPrice.Text = "";
            txtManufactureDate.Text = "";
            txtExpiredDate.Text = "";
            txtNoOfSheets.Text = "";
            if (ddlMedicineType.Items.Count > 1)
            {
                ddlMedicineType.SelectedIndex = 0;
            }

            lblMessage.Text = "";
        }

        protected void btnGetAll_Click(object sender, EventArgs e)
        {
            GetGrid();
        }

        protected void btnExcel_Click(object sender, EventArgs e)
        {
          
            SqlConnection Con = new SqlConnection(strcon);
            SqlCommand Cmd = new SqlCommand("GetAllMedicineDetails", Con);
            Cmd.CommandType = System.Data.CommandType.StoredProcedure;
            try
            {
                Con.Open();
                SqlDataReader rdr = Cmd.ExecuteReader();
                if (rdr.HasRows)
                {
                    DataTable dt = new DataTable();
                    dt.Load(rdr);

                    // var response=HttpContext.Current.Response;
                    OfficeOpenXml.ExcelPackage.LicenseContext = OfficeOpenXml.LicenseContext.NonCommercial;
                    OfficeOpenXml.ExcelPackage pkg = new OfficeOpenXml.ExcelPackage();
                    OfficeOpenXml.ExcelWorksheet ws = pkg.Workbook.Worksheets.Add("Medicine");
                    int k = 2;
                    ws.Cells["A1"].Value = "MedicineID";
                    ws.Cells["B1"].Value = "MedicineName";
                    ws.Cells["C1"].Value = "Manufacture";
                    ws.Cells["D1"].Value = "Price";
                    ws.Cells["E1"].Value = "MedicineType";
                    ws.Cells["F1"].Value = "ManufactureDate";
                    ws.Cells["G1"].Value = "ExpiredDate";
                    ws.Cells["H1"].Value = "Sheets";

                    foreach (DataRow row in dt.Rows)
                    {

                        ws.Cells["A" + k.ToString()].Value = row["MedicineID"].ToString();
                        ws.Cells["B" + k.ToString()].Value = row["MedicineName"].ToString();
                        ws.Cells["C" + k.ToString()].Value = row["Manufacture"].ToString();
                        ws.Cells["D" + k.ToString()].Value = Convert.ToDecimal(row["Price"]).ToString("#,####.00");
                        ws.Cells["E" + k.ToString()].Value = row["MedicineType"].ToString();
                        ws.Cells["F" + k.ToString()].Value = Convert.ToDateTime(row["ManufactureDate"]).ToString("dd-MM-yyyy");
                        ws.Cells["G" + k.ToString()].Value = Convert.ToDateTime(row["ExpiredDate"]).ToString("dd-MM-yyyy");
                        ws.Cells["H" + k.ToString()].Value = row["Sheets"].ToString();
                        k++;
                    }
                    pkg.Save();

                    var response = System.Web.HttpContext.Current.Response;
                    response.AppendHeader("Content-Disposition", "attachment; filename=MedicineDetails.xlsx");
                    //add the required content here
                    response.ContentType = "application/vnd.Openxml-formats-Officedocument.Spreadsheetxml.Sheet";
                    //write the bytes to the file and end the response
                    Byte[] fileBytes = pkg.GetAsByteArray();
                    response.BinaryWrite(fileBytes);
                    HttpContext.Current.ApplicationInstance.CompleteRequest();
                    response.End();
                    pkg.Dispose();
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = ex.Message;
            }
            finally
            {
                if (Con.State == System.Data.ConnectionState.Open)
                {
                    Con.Close();
                }
            }

        }

        protected void btnPdfDownload_Click(object sender, EventArgs e)
        {
            try
            {
                string filepath = "P:\\practice\\MyWebApp1\\Assets\\file4.pdf";

                using (PdfWriter write = new PdfWriter(filepath))
                {
                    using (PdfDocument pdf = new PdfDocument(write))
                    {
                        Document doc = new Document(pdf, PageSize.A4);
                        PdfCanvas canvus = new PdfCanvas(pdf.AddNewPage());
                        PdfFont font = PdfFontFactory.CreateFont();
                        canvus.BeginText();

                        canvus.SetFontAndSize(font, 12);
                        canvus.SetTextMatrix(150, 500);
                        canvus.ShowText("this is pdf");

                        canvus.EndText();

                        canvus.MoveTo(150, 200);
                        canvus.LineTo(350, 400);
                        canvus.Stroke();

                        canvus.Ellipse(100, 200, 300, 400);
                        canvus.Stroke();

                        canvus.Rectangle(100, 200, 200, 200);
                        canvus.Stroke();

                    }
                }
            }

            catch (Exception ex)
            {
                lblMessage.Text = ex.Message;
            }
           
        }
    } 
}