<%@ Page Title="" Language="C#" MasterPageFile="~/StudentProject.Master" AutoEventWireup="true" CodeBehind="frmSchoolAdmission.aspx.cs" Inherits="MyWebApp1.WebForm11" %>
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
        <td colspan="5">
            <h1 class="auto-style2">Admission</h1>
        </td>
    </tr>
    <tr>
        <td>Admission No</td>
        <td>
            <asp:TextBox ID="txtAdmissionNo" runat="server" ValidationGroup="get"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvAdmissionNo" runat="server" ControlToValidate="txtAdmissionNo" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
        <td>
            <asp:Button ID="btnGet" runat="server" OnClick="btnGet_Click" Text="Get" />
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>Name</td>
        <td>
            <asp:TextBox ID="txtName" runat="server" ValidationGroup="Submit"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName" ErrorMessage="*" ForeColor="Red" ValidationGroup="Submit"></asp:RequiredFieldValidator>
        </td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>Father</td>
        <td>
            <asp:TextBox ID="txtFather" runat="server" ValidationGroup="Submit"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvFather" runat="server" ControlToValidate="txtFather" ErrorMessage="*" ForeColor="Red" ValidationGroup="Submit"></asp:RequiredFieldValidator>
        </td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>Class</td>
        <td>
            <asp:DropDownList ID="ddlClass" runat="server">
            </asp:DropDownList>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvClass" runat="server" ControlToValidate="ddlClass" ErrorMessage="*" ForeColor="Red" ValidationGroup="Submit"></asp:RequiredFieldValidator>
        </td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>Section</td>
        <td>
            <asp:DropDownList ID="ddlSection" runat="server">
            </asp:DropDownList>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvSection" runat="server" ControlToValidate="ddlSection" ErrorMessage="*" ForeColor="Red" ValidationGroup="Submit"></asp:RequiredFieldValidator>
        </td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>Join Date</td>
        <td>
            <asp:TextBox ID="txtDate" runat="server" TextMode="Date" ValidationGroup="Submit"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvDate" runat="server" ControlToValidate="txtDate" ErrorMessage="*" ForeColor="Red" ValidationGroup="Submit"></asp:RequiredFieldValidator>
        </td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>&nbsp;</td>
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
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style2" colspan="5">
            <asp:Button ID="btnSubmit" runat="server" Text="Submit" OnClick="btnSubmit_Click" />
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:Button ID="btnClear" runat="server" OnClick="btnClear_Click" Text="Clear" />
            <br />
            <asp:Label ID="lblMessage" runat="server"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="auto-style2" colspan="5">
            &nbsp;</td>
    </tr>
</table>
</asp:Content>
