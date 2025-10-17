<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frmMarksMemo.aspx.cs" Inherits="MyWebApp1.frmMarksMemo" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 64%;
        }
        .auto-style2 {
            height: 109px;
            text-align: center;
        }
        .auto-style3 {
            text-align: center;
        }
        .auto-style4 {
            width: 325px;
        }
        .auto-style5 {
            width: 281px;
        }
        .auto-style7 {
            width: 146px;
        }
        .auto-style8 {
            width: 208px;
        }
        .auto-style9 {
            width: 92px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table align="center" class="auto-style1">
                <tr>
                    <td class="auto-style2" colspan="6">
                        <h1>
                            <asp:Label ID="lblOU" runat="server" Text="Osmania University"></asp:Label>
                        </h1>
                        <h2>
                            <asp:Label ID="lblFOE" runat="server" Text="Faculty of Engineering"></asp:Label>
                        </h2>
                    </td>
                    <td class="auto-style2">
                        &nbsp;</td>
                    <td class="auto-style2">
                        &nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style7">&nbsp;</td>
                    <td class="auto-style4">&nbsp;</td>
                    <td class="auto-style5">&nbsp;</td>
                    <td class="auto-style8">&nbsp;</td>
                    <td class="auto-style9">
                        <h4>
                        <asp:Label ID="lblDate" runat="server" Text="Date"></asp:Label>
                        </h4>
                    </td>
                    <td>
                        <asp:TextBox ID="txtDate" runat="server" TextMode="Date"></asp:TextBox>
                    </td>
                    <td>
                        <asp:RangeValidator ID="rvDate" runat="server" ControlToValidate="txtDate" ErrorMessage="Out Of Range" ForeColor="Red" MaximumValue="30-12-2025" MinimumValue="01-12-2024" Type="Date"></asp:RangeValidator>
                    </td>
                    <td>
                        &nbsp;</td>
                </tr>
                <tr>
                    <td colspan="6">
                        <h4 class="auto-style3">
                            <asp:Label ID="lblsem" runat="server" Text="IV Semester of II/IV Year of ECE "></asp:Label>
                        </h4>
                    </td>
                    <td>
                        &nbsp;</td>
                    <td>
                        &nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style7">&nbsp;</td>
                    <td class="auto-style4">&nbsp;</td>
                    <td class="auto-style5">&nbsp;</td>
                    <td class="auto-style8">&nbsp;</td>
                    <td class="auto-style9">&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td colspan="6">
                        <h3 class="auto-style3">
                            <asp:Label ID="Label1" runat="server" Text="Marks Memo"></asp:Label>
                        </h3>
                    </td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style7">
                        <h4>
                            <asp:Label ID="lblAdmissionNo" runat="server" Text="Admission No"></asp:Label>
                        </h4>
                    </td>
                    <td class="auto-style4">
                        <asp:TextBox ID="txtAdmissionNo" runat="server"></asp:TextBox>
                    </td>
                    <td class="auto-style5">
                        <asp:RequiredFieldValidator ID="rfvAdmissionNo" runat="server" ControlToValidate="txtAdmissionNo" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                        <asp:RequiredFieldValidator ID="rfvAdmissionNo1" runat="server" ControlToValidate="txtAdmissionNo" ErrorMessage="*" ForeColor="Red" ValidationGroup="pdfdownload"></asp:RequiredFieldValidator>
                    </td>
                    <td class="auto-style8">
                        <asp:RequiredFieldValidator ID="rfvAdmissionNo0" runat="server" ControlToValidate="txtAdmissionNo" ErrorMessage="*" ForeColor="Red" ValidationGroup="get"></asp:RequiredFieldValidator>
                    </td>
                    <td class="auto-style9">
                        <asp:Button ID="pdfbutton" runat="server" OnClick="pdfbutton_Click" Text="Memo Pdf Download" ValidationGroup="pdfdownload" />
                    </td>
                    <td>&nbsp;</td>
                    <td>
                        <asp:Button ID="btnGet" runat="server" OnClick="btnGet_Click" Text="Get" ValidationGroup="get" />
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style7">
                        <h4>
                            <asp:Label ID="lblName" runat="server" Text="Name"></asp:Label>
                        </h4>
                    </td>
                    <td class="auto-style4">
                        <asp:TextBox ID="txtName" runat="server"></asp:TextBox>
                    </td>
                    <td class="auto-style5">
                        <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                    <td class="auto-style8">&nbsp;</td>
                    <td class="auto-style9">
                        <h4>
                            <asp:Label ID="lblsodo" runat="server" Text="S/O D/O"></asp:Label>
                        </h4>
                    </td>
                    <td>
                        <asp:TextBox ID="txtsodo" runat="server"></asp:TextBox>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="rfvsodo" runat="server" ControlToValidate="txtsodo" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style7">&nbsp;</td>
                    <td class="auto-style4">&nbsp;</td>
                    <td class="auto-style5">&nbsp;</td>
                    <td class="auto-style8">&nbsp;</td>
                    <td class="auto-style9">&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style7">
                        <h4>
                            <asp:Label ID="lblslno" runat="server" Text="SL NO"></asp:Label>
                        </h4>
                    </td>
                    <td class="auto-style4">
                        <h4>
                            <asp:Label ID="lblSubject" runat="server" Text="Subject"></asp:Label>
                        </h4>
                    </td>
                    <td class="auto-style5">
                        <h4>
                            <asp:Label ID="lblMaxMarks" runat="server" Text="MaxMarks"></asp:Label>
                        </h4>
                    </td>
                    <td class="auto-style8">
                        <h4>
                            <asp:Label ID="lblPassMarks" runat="server" Text="Pass Marks"></asp:Label>
                        </h4>
                    </td>
                    <td class="auto-style9">
                        <h4>
                            <asp:Label ID="lblScored" runat="server" Text="Scored"></asp:Label>
                        </h4>
                    </td>
                    <td>
                        <h4>
                            <asp:Label ID="lblResult" runat="server" Text="Result"></asp:Label>
                        </h4>
                    </td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style7">
                        <h4>
                            <asp:Label ID="lbl1" runat="server" Text="1."></asp:Label>
                        </h4>
                    </td>
                    <td class="auto-style4">
                        <h4>
                            <asp:Label ID="lblMP" runat="server" Text="Matlab Programming"></asp:Label>
                        </h4>
                    </td>
                    <td class="auto-style5">
                        <h4>
                            <asp:Label ID="lbl100" runat="server" Text="100"></asp:Label>
                        </h4>
                    </td>
                    <td class="auto-style8">
                        <h4>
                            <asp:Label ID="lbl35" runat="server" Text="35"></asp:Label>
                        </h4>
                    </td>
                    <td class="auto-style9">
                        <asp:TextBox ID="txtMP" runat="server"  style="text-align:right" TextMode="Number"></asp:TextBox>
                    </td>
                    <td>
                        <asp:Label ID="lblMPPF" runat="server"></asp:Label>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="rfvMP" runat="server" ControlToValidate="txtMP" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                    <td>
                        &nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style7">
                        <h4>
                            <asp:Label ID="lbl2" runat="server" Text="2."></asp:Label>
                        </h4>
                    </td>
                    <td class="auto-style4">
                        <h4>
                            <asp:Label ID="lblSAS" runat="server" Text="Signals and Systems"></asp:Label>
                        </h4>
                    </td>
                    <td class="auto-style5">
                        <h4>
                            <asp:Label ID="lbl101" runat="server" Text="100"></asp:Label>
                        </h4>
                    </td>
                    <td class="auto-style8">
                        <h4>
                            <asp:Label ID="lbl106" runat="server" Text="35"></asp:Label>
                        </h4>
                    </td>
                    <td class="auto-style9">
                        <asp:TextBox ID="txtSAS" runat="server" style="text-align:right" TextMode="Number"></asp:TextBox>
                    </td>
                    <td>
                        <asp:Label ID="lblSASPF" runat="server"></asp:Label>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="rfvsas" runat="server" ControlToValidate="txtSAS" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                    <td>
                        &nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style7">
                        <h4>
                            <asp:Label ID="lbl3" runat="server" Text="3."></asp:Label>
                        </h4>
                    </td>
                    <td class="auto-style4">
                        <h4>
                            <asp:Label ID="lblDLD" runat="server" Text="Digital Logic Design"></asp:Label>
                        </h4>
                    </td>
                    <td class="auto-style5">
                        <h4>
                            <asp:Label ID="lbl102" runat="server" Text="100"></asp:Label>
                        </h4>
                    </td>
                    <td class="auto-style8">
                        <h4>
                            <asp:Label ID="lbl107" runat="server" Text="35"></asp:Label>
                        </h4>
                    </td>
                    <td class="auto-style9">
                        <asp:TextBox ID="txtDLD" runat="server" style="text-align:right"  TextMode="Number"></asp:TextBox>
                    </td>
                    <td>
                        <asp:Label ID="lblDLDPF" runat="server"></asp:Label>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtDLD" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                    <td>
                        &nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style7">
                        <h4>
                            <asp:Label ID="lbl4" runat="server" Text="4."></asp:Label>
                        </h4>
                    </td>
                    <td class="auto-style4">
                        <h4>
                            <asp:Label ID="lblVLSLD" runat="server" Text="VLSI Design"></asp:Label>
                        </h4>
                    </td>
                    <td class="auto-style5">
                        <h4>
                            <asp:Label ID="lbl103" runat="server" Text="100"></asp:Label>
                        </h4>
                    </td>
                    <td class="auto-style8">
                        <h4>
                            <asp:Label ID="lbl108" runat="server" Text="35"></asp:Label>
                        </h4>
                    </td>
                    <td class="auto-style9">
                        <asp:TextBox ID="txtVLSI" runat="server" style="text-align:right" TextMode="Number"></asp:TextBox>
                    </td>
                    <td>
                        <asp:Label ID="lblVLSIPF" runat="server"></asp:Label>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="rfvvlsi" runat="server" ControlToValidate="txtVLSI" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                    <td>
                        &nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style7">
                        <h4>
                            <asp:Label ID="lbl5" runat="server" Text="5."></asp:Label>
                        </h4>
                    </td>
                    <td class="auto-style4">
                        <h4>
                            <asp:Label ID="lblDSP" runat="server" Text="Digital Signal Processing"></asp:Label>
                        </h4>
                    </td>
                    <td class="auto-style5">
                        <h4>
                            <asp:Label ID="lbl104" runat="server" Text="100"></asp:Label>
                        </h4>
                    </td>
                    <td class="auto-style8">
                        <h4>
                            <asp:Label ID="lbl109" runat="server" Text="35"></asp:Label>
                        </h4>
                    </td>
                    <td class="auto-style9">
                        <asp:TextBox ID="txtDSP" runat="server" style="text-align:right" TextMode="Number"></asp:TextBox>
                    </td>
                    <td>
                        <asp:Label ID="lblDSPPF" runat="server"></asp:Label>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="rfvdsp" runat="server" ControlToValidate="txtDSP" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                    <td>
                        &nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style7">
                        <h4>
                            <asp:Label ID="lbl6" runat="server" Text="6."></asp:Label>
                        </h4>
                    </td>
                    <td class="auto-style4">
                        <h4>
                            <asp:Label ID="lblEMTL" runat="server" Text="EMTL"></asp:Label>
                        </h4>
                    </td>
                    <td class="auto-style5">
                        <h4>
                            <asp:Label ID="lbl105" runat="server" Text="100"></asp:Label>
                        </h4>
                    </td>
                    <td class="auto-style8">
                        <h4>
                            <asp:Label ID="lbl110" runat="server" Text="35"></asp:Label>
                        </h4>
                    </td>
                    <td class="auto-style9">
                        <asp:TextBox ID="txtEMTL" runat="server" style="text-align:right" TextMode="Number"></asp:TextBox>
                    </td>
                    <td>
                        <asp:Label ID="lblEMTLPF" runat="server"></asp:Label>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="rfvemtl" runat="server" ControlToValidate="txtEMTL" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                    <td>
                        &nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style7">&nbsp;</td>
                    <td class="auto-style4">&nbsp;</td>
                    <td class="auto-style5">&nbsp;</td>
                    <td class="auto-style8">&nbsp;</td>
                    <td class="auto-style9">&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style7">&nbsp;</td>
                    <td class="auto-style4">&nbsp;</td>
                    <td class="auto-style5">&nbsp;</td>
                    <td class="auto-style8">&nbsp;</td>
                    <td class="auto-style9">&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style3" colspan="6">
                        <asp:Button ID="btnSubmit" runat="server" OnClick="btnSubmit_Click" Text="Submit" ForeColor="Green" />
                    &nbsp;&nbsp;&nbsp;&nbsp;
                        <asp:Button ID="btnUpdate" runat="server" OnClick="btnUpdate_Click" Text="Update" />
&nbsp;&nbsp;&nbsp;&nbsp;
                        <asp:Button ID="btnDelete" runat="server" ForeColor="Red" OnClick="btnDelete_Click" Text="Delete" />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                        <asp:Button ID="btnClear" runat="server" OnClick="btnClear_Click" style="height: 29px" Text="Clear" ValidationGroup="clear" />
                    </td>
                    <td class="auto-style3">&nbsp;</td>
                    <td class="auto-style3">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style3" colspan="6">&nbsp;</td>
                    <td class="auto-style3">&nbsp;</td>
                    <td class="auto-style3">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style3" colspan="6">
                        <asp:Label ID="Label2" runat="server" Text="TOTAL:"></asp:Label>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                        <asp:Label ID="lblTotal" runat="server"></asp:Label>
                    </td>
                    <td class="auto-style3">&nbsp;</td>
                    <td class="auto-style3">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style3" colspan="6">
                        <asp:Label ID="Label3" runat="server" Text="PERCENTAGE:"></asp:Label>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                        <asp:Label ID="lblPercentage" runat="server"></asp:Label>
                    </td>
                    <td class="auto-style3">&nbsp;</td>
                    <td class="auto-style3">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style3" colspan="6">
                        <asp:Label ID="lblmsg" runat="server"></asp:Label>
                    </td>
                    <td class="auto-style3">&nbsp;</td>
                    <td class="auto-style3">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style3" colspan="6">
                        <asp:Button ID="btnGetAll" runat="server" OnClick="btnGetAll_Click" Text="GetAll" ValidationGroup="getall" />
                    </td>
                    <td class="auto-style3">&nbsp;</td>
                    <td class="auto-style3">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style3" colspan="6">
                        <asp:GridView ID="GVMarks" runat="server">
                        </asp:GridView>
                    </td>
                    <td class="auto-style3">&nbsp;</td>
                    <td class="auto-style3">&nbsp;</td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
