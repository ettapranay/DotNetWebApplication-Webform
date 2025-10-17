using iText.IO.Font.Constants;
using iText.IO.Image;
using iText.Kernel.Font;
using iText.Kernel.Geom;
using iText.Kernel.Pdf;
using iText.Layout;
using iText.Layout.Element;
using iText.Layout.Properties;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;

namespace MyWebApp1
{
    public partial class frmMarksMemo : System.Web.UI.Page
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
            SqlCommand cmd = new SqlCommand("GetAllMemoMarks");
            cmd.Connection = con;
            cmd.CommandType = CommandType.StoredProcedure;


            try
            {
                con.Open();
                SqlDataReader rdr = cmd.ExecuteReader();
                if (rdr.HasRows)
                {
                    // rdr.Read();
                    GVMarks.DataSource = rdr;
                    GVMarks.DataBind();
                    lblmsg.Text = "Success! Data Found";

                }
                else
                {
                    lblmsg.Text = "Data Not Found";
                }
            }
            catch (Exception ex)
            {
                lblmsg.Text = "Error in getting data." + ex.Message;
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

            int MP, SAS, DLD, VLSI, DSP, EMTL, TOTAL;
            double percentage;
            if (txtAdmissionNo.Text == "null" || txtAdmissionNo.Text == "")
            {
                lblmsg.Text = "Enter Valid Admission No";
                return;
            }
            if (txtName.Text == "null" || txtName.Text == "")
            {
                lblmsg.Text = "Enter Valid Name";
                return;
            }
            if (txtsodo.Text == "null" || txtsodo.Text == "")
            {
                lblmsg.Text = "Enter Valid S/O D/O";
                return;
            }

            if (txtMP.Text == "null" || txtMP.Text == "")
            {
                lblmsg.Text = "Enter Valid Matlab Programming Marks";
                return;
            }
            if (txtSAS.Text == "null" || txtSAS.Text == "")
            {
                lblmsg.Text = "Enter Valid Signals And Systems Marks";
                return;
            }
            if (txtDLD.Text == "null" || txtDLD.Text == "")
            {
                lblmsg.Text = "Enter Valid Digital Logic Designs Marks";
                return;
            }
            if (txtVLSI.Text == "null" || txtVLSI.Text == "")
            {
                lblmsg.Text = "Enter Valid VLSI Marks";
                return;
            }
            if (txtDSP.Text == "null" || txtDSP.Text == "")
            {
                lblmsg.Text = "Enter Valid Digital Signal Processing Marks";
                return;
            }
            if (txtEMTL.Text == "null" || txtEMTL.Text == "")
            {
                lblmsg.Text = "Enter Valid EMTL Marks";
                return;
            }

            MP = Convert.ToInt32(txtMP.Text);
            SAS = Convert.ToInt32(txtSAS.Text);
            DLD = Convert.ToInt32(txtDLD.Text);
            VLSI = Convert.ToInt32(txtVLSI.Text);
            DSP = Convert.ToInt32(txtDSP.Text);
            EMTL=Convert.ToInt32(txtEMTL.Text);


            if (MP < 0 || MP > 100)
            {
                lblMPPF.Text = "Enter Matlab Programming Marks in 0 to 100 range";
                return;
            }
            if (MP >= 35)
            {
                lblMPPF.Text = "PASS";
                lblMPPF.ForeColor = System.Drawing.Color.Green;
            }
            else
            {
                lblMPPF.Text = "Fail";
                lblMPPF.ForeColor = System.Drawing.Color.Red;
                //return;
            }

            if (SAS < 0 || SAS > 100)
            {
                lblSASPF.Text = "Enter Signals And Systems Marks in 0 to 100 range";
                return;
            }
            if (SAS >= 35)
            {
                lblSASPF.Text = "PASS";
                lblSASPF.ForeColor = System.Drawing.Color.Green;
            }
            else
            {
                lblSASPF.Text = "Fail";
                lblSASPF.ForeColor = System.Drawing.Color.Red;
               // return;
            }

            if (DLD < 0 || DLD > 100)
            {
                lblDLDPF.Text = "Enter Digital Logic Design Marks in 0 to 100 range";
                return;
            }
            if (DLD >= 35)
            {
                lblDLDPF.Text = "PASS";
                lblDLDPF.ForeColor = System.Drawing.Color.Green;
            }
            else
            {
                lblDLDPF.Text = "Fail";
                lblDLDPF.ForeColor = System.Drawing.Color.Red;
                //return;
            }

            if (VLSI < 0 || VLSI > 100)
            {
                lblVLSIPF.Text = "Enter VLSI Design Marks in 0 to 100 range";
                return;
            }
            if (VLSI >= 35)
            {
                lblVLSIPF.Text = "PASS";
                lblVLSIPF.ForeColor = System.Drawing.Color.Green;
            }
            else
            {
                lblVLSIPF.Text = "Fail";
                lblVLSIPF.ForeColor = System.Drawing.Color.Red;
                //return;
            }

            if (DSP < 0 || DSP > 100)
            {
                lblDSPPF.Text = "Enter Digital Signal Processing Marks in 0 to 100 range";
                return;
            }
            if (DSP >= 35)
            {
                lblDSPPF.Text = "PASS";
                lblDSPPF.ForeColor = System.Drawing.Color.Green;
            }
            else
            {
                lblDSPPF.Text = "Fail";
                lblDSPPF.ForeColor = System.Drawing.Color.Red;
                //return;
            }

            
            if (EMTL < 0 || EMTL > 100)
            {
                lblEMTLPF.Text = "Enter EMTL Marks in 0 to 100 range";
                //return;
            }
            if (DSP >= 35)
            {
                lblEMTLPF.Text = "PASS";
                lblEMTLPF.ForeColor = System.Drawing.Color.Green;
            }
            else
            {
                lblEMTLPF.Text = "Fail";
                lblEMTLPF.ForeColor = System.Drawing.Color.Red;
                //return;
            }



            TOTAL = MP + SAS + DLD + VLSI + DSP + EMTL;
            lblTotal.Text = TOTAL.ToString();

            percentage = (TOTAL / 600.0) * 100.0;
            lblPercentage.Text = percentage.ToString();

            if (lblMPPF.Text=="PASS" && lblSASPF.Text=="PASS" && lblDLDPF.Text=="PASS" && lblVLSIPF.Text=="PASS" && lblDSPPF.Text=="PASS" && lblEMTLPF.Text=="PASS" )
            {
                lblmsg.Text = "CONGRATS: ALL SUBJECTS PASSED";
                lblmsg.ForeColor = System.Drawing.Color.Green;
            }
            else
            {
                lblmsg.Text = "Fail";
                lblmsg.ForeColor = System.Drawing.Color.Red;
                return;
            }



            SqlConnection con = new SqlConnection(strcon);
            SqlCommand cmd = new SqlCommand("IUDMemoMarks");
            cmd.Connection = con;
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.CommandText = "IUDMemoMarks";
            cmd.Parameters.AddWithValue("@Actiontmp", "ADD");
            cmd.Parameters.AddWithValue("@AdmissionNotmp", txtAdmissionNo.Text.Trim());
            cmd.Parameters.AddWithValue("@Nametmp", txtName.Text.Trim());
            cmd.Parameters.AddWithValue("@sodotmp", txtsodo.Text.Trim());
            cmd.Parameters.AddWithValue("@Datetmp", txtDate.Text.Trim());
            cmd.Parameters.AddWithValue("@MPtmp", txtMP.Text.Trim());
            cmd.Parameters.AddWithValue("@SAStmp", txtSAS.Text.Trim());
            cmd.Parameters.AddWithValue("@DLDtmp", txtDLD.Text.Trim());
            cmd.Parameters.AddWithValue("@VLSItmp", txtVLSI.Text.Trim());
            cmd.Parameters.AddWithValue("@DSPtmp", txtDSP.Text.Trim());
            cmd.Parameters.AddWithValue("@EMTLtmp", txtEMTL.Text.Trim());
            cmd.Parameters.AddWithValue("@Totaltmp", lblTotal.Text.Trim());
            cmd.Parameters.AddWithValue("@Percentagetmp", lblPercentage.Text.Trim());


            try
            {
                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
                lblmsg.Text = "Data Inserted!";
                GetGrid();
            }
            catch (Exception ex)
            {
                lblmsg.Text = "error in the page.";
                lblmsg.Text = "error " + ex.Message;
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
            string str = txtAdmissionNo.Text.Trim();
            if (str == null || str == "")
            {
                lblmsg.Text = "Enter valid Admission No";
                return;
            }


            SqlConnection con = new SqlConnection(strcon);
            SqlCommand cmd = new SqlCommand("GetMemoMarks");
            cmd.Connection = con;
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@AdmissionNotmp", txtAdmissionNo.Text.Trim());

            try
            {
                con.Open();
                SqlDataReader rdr = cmd.ExecuteReader();
                if (rdr.HasRows)
                {
                    rdr.Read();
                    txtName.Text = rdr["Name"].ToString();
                    txtsodo.Text = rdr["sodo"].ToString();
                    txtDate.Text = Convert.ToDateTime(rdr["Date"].ToString()).ToString("yyyy-MM-dd");
                    txtMP.Text = rdr["MP"].ToString();
                    txtSAS.Text = rdr["SAS"].ToString();
                    txtDLD.Text = rdr["DLD"].ToString();
                    txtVLSI.Text = rdr["VLSI"].ToString();
                    txtDSP.Text = rdr["DSP"].ToString();
                    txtEMTL.Text = rdr["EMTL"].ToString();
                    lblTotal.Text = rdr["Total"].ToString();
                    lblPercentage.Text = rdr["Percentage"].ToString();

                    lblmsg.Text = "Success! Data Found";

                }
                else
                {
                    lblmsg.Text = "Data Not Found";
                }
            }
            catch (Exception ex)
            {
                lblmsg.Text = "Error in getting data." + ex.Message;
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
            SqlCommand cmd = new SqlCommand("IUDMemoMarks", con);
            //cmd.Connection = con;
            cmd.CommandType = CommandType.StoredProcedure;
            //cmd.CommandText = "UpdateApplication";
            cmd.Parameters.AddWithValue("@Actiontmp", "UPDATE");
            cmd.Parameters.AddWithValue("@AdmissionNotmp", txtAdmissionNo.Text.Trim());
            cmd.Parameters.AddWithValue("@Nametmp", txtName.Text.Trim());
            cmd.Parameters.AddWithValue("@sodotmp", txtsodo.Text.Trim());
            cmd.Parameters.AddWithValue("@Datetmp", txtDate.Text.Trim());
            cmd.Parameters.AddWithValue("@MPtmp", txtMP.Text.Trim());
            cmd.Parameters.AddWithValue("@SAStmp", txtSAS.Text.Trim());
            cmd.Parameters.AddWithValue("@DLDtmp", txtDLD.Text.Trim());
            cmd.Parameters.AddWithValue("@VLSItmp", txtVLSI.Text.Trim());
            cmd.Parameters.AddWithValue("@DSPtmp", txtDSP.Text.Trim());
            cmd.Parameters.AddWithValue("@EMTLtmp", txtEMTL.Text.Trim());
            cmd.Parameters.AddWithValue("@Totaltmp", lblTotal.Text.Trim());
            cmd.Parameters.AddWithValue("@Percentagetmp", lblPercentage.Text.Trim());


            try
            {
                con.Open();
                int row = cmd.ExecuteNonQuery();
                // con.Close();
                lblmsg.Text = "UPDATED SUCESSFULLY";
                lblmsg.ForeColor = System.Drawing.Color.CadetBlue;
                //GetGrid();
            }
            catch (Exception ex)
            {
                lblmsg.Text = "ErrorInPage";
                lblmsg.Text = "Error" + ex.Message;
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
            SqlCommand cmd = new SqlCommand("IUDMemoMarks", con);

            cmd.CommandType = CommandType.StoredProcedure;

            cmd.Parameters.AddWithValue("@Actiontmp", "DELETE");
            cmd.Parameters.AddWithValue("@AdmissionNotmp", txtAdmissionNo.Text.Trim());
            cmd.Parameters.AddWithValue("@Nametmp", txtName.Text.Trim());
            cmd.Parameters.AddWithValue("@sodotmp", txtsodo.Text.Trim());
            cmd.Parameters.AddWithValue("@Datetmp", txtDate.Text.Trim());
            cmd.Parameters.AddWithValue("@MPtmp", txtMP.Text.Trim());
            cmd.Parameters.AddWithValue("@SAStmp", txtSAS.Text.Trim());
            cmd.Parameters.AddWithValue("@DLDtmp", txtDLD.Text.Trim());
            cmd.Parameters.AddWithValue("@VLSItmp", txtVLSI.Text.Trim());
            cmd.Parameters.AddWithValue("@DSPtmp", txtDSP.Text.Trim());
            cmd.Parameters.AddWithValue("@EMTLtmp", txtEMTL.Text.Trim());
            cmd.Parameters.AddWithValue("@Totaltmp", lblTotal.Text.Trim());
            cmd.Parameters.AddWithValue("@Percentagetmp", lblPercentage.Text.Trim());

            try
            {
                con.Open();
                SqlDataReader rdr = cmd.ExecuteReader();
                lblmsg.Text = "DELETED SUCESSFULLY";
                lblmsg.ForeColor = System.Drawing.Color.Red;
                //GetGrid();

            }

            catch (Exception ex)
            {
                lblmsg.Text = "ErrorInPage";
                lblmsg.Text = "Error" + ex.Message;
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
            txtAdmissionNo.Text = "";
            txtName.Text = "";
            txtsodo.Text = "";
            txtDate.Text = "";
            txtMP.Text = "";
            txtSAS.Text = "";
            txtDLD.Text = "";
            txtVLSI.Text = "";
            txtDSP.Text = "";
            txtEMTL.Text = "";
            lblTotal.Text = "";
            lblPercentage.Text = "";
            lblmsg.Text = "";
            lblMPPF.Text = "";
            lblEMTLPF.Text = "";
            lblDSPPF.Text = "";
            lblVLSIPF.Text = "";
            lblDLDPF.Text = "";
            lblSASPF.Text = "";
        }

        protected void btnGetAll_Click(object sender, EventArgs e)
        {
            GetGrid();
        }


        protected void pdfbutton_Click(object sender, EventArgs e)
        {
            string admissionNo = txtAdmissionNo.Text.Trim();

            if (string.IsNullOrEmpty(admissionNo))
            {
                lblmsg.Text = "Enter valid Admission No";
                return;
            }

            SqlConnection con = new SqlConnection(strcon);
            SqlCommand cmd = new SqlCommand("GetMemoMarks", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@AdmissionNotmp", admissionNo);

            try
            {
                con.Open();
                SqlDataReader rdr = cmd.ExecuteReader();

                if (!rdr.HasRows)
                {
                    lblmsg.Text = "Data Not Found";
                    return;
                }

                rdr.Read();

                // Fetch data from DB
                string name = rdr["Name"].ToString();
                string sodo = rdr["sodo"].ToString();
                string date = Convert.ToDateTime(rdr["Date"]).ToString("yyyy-MM-dd");
                string mp = rdr["MP"].ToString();
                string sas = rdr["SAS"].ToString();
                string dld = rdr["DLD"].ToString();
                string vlsi = rdr["VLSI"].ToString();
                string dsp = rdr["DSP"].ToString();
                string emtl = rdr["EMTL"].ToString();
                string total = rdr["Total"].ToString();
                string percentage = rdr["Percentage"].ToString();

                rdr.Close();
                con.Close();

                // Setup PDF in memory
                using (MemoryStream ms = new MemoryStream())
                {
                    PdfWriter writer = new PdfWriter(ms);
                    PdfDocument pdf = new PdfDocument(writer);
                    Document doc = new Document(pdf, PageSize.A4);
                    PdfFont font = PdfFontFactory.CreateFont(StandardFonts.HELVETICA);
                    PdfFont boldFont = PdfFontFactory.CreateFont(StandardFonts.HELVETICA_BOLD);
                    doc.SetFont(font);

                    // Add logo (from local path, not web URL)                 
                    string imagePath = @"P:\practice\MyWebApp1\Assets\JNTU_Hyderabad_logo.png";
                    ImageData imageData = ImageDataFactory.Create(imagePath);
                    iText.Layout.Element.Image img = new iText.Layout.Element.Image(imageData)
                        .ScaleAbsolute(80, 80)
                        .SetFixedPosition(50, 750);
                    doc.Add(img);

                    doc.Add(new Paragraph("\n\n\n\n"));
                    doc.Add(new Paragraph("Jawaharlal Nehru Technological University, Hyderabad")
                        .SetFont(boldFont)
                        .SetFontSize(16)
                        .SetTextAlignment(TextAlignment.CENTER));



                    doc.Add(new Paragraph("Semester Marks Memo")
                        .SetFont(boldFont)
                        .SetFontSize(14)
                        .SetTextAlignment(TextAlignment.CENTER));


                    doc.Add(new Paragraph("\n"));

                    // Student Info
                    doc.Add(new Paragraph($"Name: {name}").SetFontSize(12));
                    doc.Add(new Paragraph($"Admission No: {admissionNo}").SetFontSize(12));
                    doc.Add(new Paragraph($"S/o, D/o: {sodo}").SetFontSize(12));
                    doc.Add(new Paragraph($"Date: {date}").SetFontSize(12));
                    doc.Add(new Paragraph("\n"));

         
                    // Create Table for Marks
                    iText.Layout.Element.Table table = new iText.Layout.Element.Table(new float[] { 1, 5, 2, 2, 2, 2 });
                    table.SetWidth(UnitValue.CreatePercentValue(100));

                    // Header Row
                    table.AddHeaderCell(new Cell().Add(new Paragraph("SL NO").SetFont(boldFont)));
                    table.AddHeaderCell(new Cell().Add(new Paragraph("Subject").SetFont(boldFont)));
                    table.AddHeaderCell(new Cell().Add(new Paragraph("Max Marks").SetFont(boldFont)));
                    table.AddHeaderCell(new Cell().Add(new Paragraph("Pass Marks").SetFont(boldFont)));
                    table.AddHeaderCell(new Cell().Add(new Paragraph("Scored").SetFont(boldFont)));
                    table.AddHeaderCell(new Cell().Add(new Paragraph("Result").SetFont(boldFont)));

                    // Add Rows
                    string[] subjects = { "Matlab Programming", "Signals and Systems", "Digital Logic Design", "VLSI Design", "Digital Signal Processing", "EMTL" };
                    string[] marks = { mp, sas, dld, vlsi, dsp, emtl };

                    for (int i = 0; i < subjects.Length; i++)
                    {
                        table.AddCell((i + 1).ToString());
                        table.AddCell(subjects[i]);
                        table.AddCell("100");
                        table.AddCell("35");
                        table.AddCell(marks[i]);

                        // Result logic
                        string result = int.TryParse(marks[i], out int score) && score >= 35 ? "PASS" : "FAIL";
                        table.AddCell(result);
                    }

                    doc.Add(table);

                    // Total and Percentage
                    doc.Add(new Paragraph($"\nTotal: {total}").SetFontSize(12));
                    doc.Add(new Paragraph($"Percentage: {percentage}%").SetFontSize(12));

                    doc.Close();

                    byte[] pdfBytes = ms.ToArray();
                    Response.Clear();
                    Response.ContentType = "application/pdf";
                    Response.AddHeader("Content-Disposition", "attachment; filename=memo.pdf");
                    Response.OutputStream.Write(pdfBytes, 0, pdfBytes.Length);
                    Response.Flush();
                    Response.End();

                }

            }
            catch (Exception ex)
            {
                lblmsg.Text = "Error: " + ex.Message;
            }
            finally
            {
                if (con.State == ConnectionState.Open)
                    con.Close();
            }
        }

    }

}

