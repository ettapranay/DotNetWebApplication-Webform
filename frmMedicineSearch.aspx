<%@ Page Title="" Language="C#" MasterPageFile="~/MedicineProject.Master" AutoEventWireup="true" CodeBehind="frmMedicineSearch.aspx.cs" Inherits="MyWebApp1.WebForm14" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
    .auto-style1 {
        width: 50%;
    }
    .auto-style2 {
        text-align: center;
    }
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table align="center" class="auto-style1">
    <tr>
        <td colspan="4">
            <h1 class="auto-style2">Medicine Search</h1>
        </td>
    </tr>
    <tr>
        <td>Medicine</td>
        <td>
            <asp:DropDownList ID="ddlMedicine" runat="server">
            </asp:DropDownList>
        </td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>Medicine Name </td>
        <td>
            <asp:TextBox ID="txtMedicineName" runat="server"></asp:TextBox>
        </td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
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
            <asp:Button ID="btnSearch" runat="server" Text="Search" OnClick="btnSearch_Click" />
        </td>
    </tr>
</table>
</asp:Content>
