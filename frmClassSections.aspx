<%@ Page Title="" Language="C#" MasterPageFile="~/StudentProject.Master" AutoEventWireup="true" CodeBehind="frmClassSections.aspx.cs" Inherits="MyWebApp1.WebForm10" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
    .auto-style2 {
        text-align: center;
    }
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table align="center" class="auto-stCode</td>
        <td>
            <asp:TextBox ID="txtCode" runat="server"></asp:TextBox>
        </td>
        <tr>
        <td colspan="4">
            <h1 class="auto-style2">Sections</h1>
            </td>
    </tr>
    <tr>
        <td>Code</td>
        <td>
            <asp:TextBox ID="txtCode1" runat="server"></asp:TextBox>
        </td>
        <td>
            <asp:Button ID="btnGet" runat="server" Text="Get" OnClick="btnGet_Click1" />
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>Section</td>
        <td>
            <asp:TextBox ID="txtSection" runat="server"></asp:TextBox>
        </td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>Date</td>
        <td>
            <asp:TextBox ID="txtDate" runat="server" TextMode="Date"></asp:TextBox>
        </td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>Message</td>
        <td>
            <asp:Label ID="lblMessage" runat="server"></asp:Label>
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
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style2" colspan="4">
            <asp:Button ID="btnSubmit" runat="server" Text="Submit" OnClick="btnSubmit_Click" />
        </td>
    </tr>
</table>
</asp:Content>
