<%@ Page Title="" Language="C#" MasterPageFile="~/MedicineProject.Master" AutoEventWireup="true" CodeBehind="frmMedicineDetails.aspx.cs" Inherits="MyWebApp1.WebForm13" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
    .auto-style1 {
        width: 50%;
    }
    .auto-style2 {
        text-align: center;
    }
        .auto-style3 {
            width: 292px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table align="center" class="auto-style1">
    <tr>
        <td colspan="4">
            <h1 class="auto-style2">&nbsp;Medicine Details</h1>
            <p class="auto-style2">
                &nbsp;</p>
        </td>
    </tr>
    <tr>
        <td>MedicineID</td>
        <td class="auto-style3">
            <asp:TextBox ID="txtmedicineID" runat="server"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvidget" runat="server" ControlToValidate="txtmedicineID" ErrorMessage="*" ForeColor="Red" ValidationGroup="get"></asp:RequiredFieldValidator>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvid" runat="server" ControlToValidate="txtmedicineID" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
        <td>
            <asp:Button ID="btnGet" runat="server" Text="Get" OnClick="btnGet_Click" ValidationGroup="get" />
        </td>
    </tr>
    <tr>
        <td>Medicine Name</td>
        <td class="auto-style3">
            <asp:TextBox ID="txtMedicineName" runat="server"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvmn" runat="server" ControlToValidate="txtMedicineName" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>Manufacure</td>
        <td class="auto-style3">
            <asp:TextBox ID="txtManufacture" runat="server"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvm" runat="server" ControlToValidate="txtManufacture" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>Price</td>
        <td class="auto-style3">
            <asp:TextBox ID="txtPrice" runat="server"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvp" runat="server" ControlToValidate="txtPrice" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>Type Of Medicine</td>
        <td class="auto-style3">
            <asp:DropDownList ID="ddlMedicineType" runat="server">
            </asp:DropDownList>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvme" runat="server" ControlToValidate="ddlMedicineType" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>Manufacture Date</td>
        <td class="auto-style3">
            <asp:TextBox ID="txtManufactureDate" runat="server" TextMode="Date"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvmd" runat="server" ControlToValidate="txtManufactureDate" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>Expired Date</td>
        <td class="auto-style3">
            <asp:TextBox ID="txtExpiredDate" runat="server" TextMode="Date"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfved" runat="server" ControlToValidate="txtExpiredDate" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>No of Sheets</td>
        <td class="auto-style3">
            <asp:TextBox ID="txtNoOfSheets" runat="server"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvs" runat="server" ControlToValidate="txtNoOfSheets" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>&nbsp;</td>
        <td class="auto-style3">&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>&nbsp;</td>
        <td class="auto-style3">&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style2" colspan="4">
            <asp:Label ID="lblMessage" runat="server"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="auto-style2" colspan="4">
            <asp:Button ID="btnSubmit" runat="server" Text="Submit" OnClick="btnSubmit_Click" />
&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:Button ID="btnUpdate" runat="server" Text="Update" OnClick="btnUpdate_Click" />
&nbsp;&nbsp;&nbsp;
            <asp:Button ID="btnDelete" runat="server" Text="Delete" OnClick="btnDelete_Click" />
&nbsp;&nbsp;&nbsp;
            <asp:Button ID="btnClear" runat="server" Text="Clear" OnClick="btnClear_Click" ValidationGroup="clear" />
        </td>
    </tr>
    <tr>
        <td class="auto-style2">
            <asp:Button ID="btnExcel" runat="server" OnClick="btnExcel_Click" Text="Excel Export" ValidationGroup="excel" />
        </td>
        <td class="auto-style3">
            <asp:Button ID="btnGetAll" runat="server" OnClick="btnGetAll_Click" Text="Get All" ValidationGroup="getall" />
        </td>
        <td>
            <asp:Button ID="btnPdfDownload" runat="server" OnClick="btnPdfDownload_Click" Text="Pdf Download" ValidationGroup="pdf" />
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td colspan="4">
            <asp:GridView ID="GridView1" runat="server">
            </asp:GridView>
        </td>
    </tr>
</table>
</asp:Content>
