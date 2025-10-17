<%@ Page Title="" Language="C#" MasterPageFile="~/StudentProfile.Master" AutoEventWireup="true" CodeBehind="StudentDetails.aspx.cs" Inherits="MyWebApp1.WebForm7" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
    .auto-style3 {
        text-align: left;
    }
    .auto-style4 {
        text-align: left;
        width: 244px;
    }
    .auto-style5 {
        text-align: center;
        height: 14px;
    }
    .auto-style6 {
        text-align: left;
        width: 164px;
    }
    .auto-style7 {
        text-align: center;
    }
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

   



    <form id="form1">
        <h2>&nbsp;</h2>
        <table align="center">
            <tr>
                <td class="auto-style3" colspan="2">
                    <h1 class="auto-style7">Student Details</h1>
                    <p class="auto-style3">
                        &nbsp;</p>
                </td>
                <td class="auto-style3">
                    &nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style4">Application ID:</td>
                <td class="auto-style6"><asp:TextBox ID="txtApplicationID" runat="server"></asp:TextBox></td>
                <td class="auto-style6">
                    <asp:RequiredFieldValidator ID="rfvApplicationid" runat="server" ControlToValidate="txtApplicationID" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style4">First Name:</td>
                <td class="auto-style6"><asp:TextBox ID="txtFName" runat="server" Height="20px" Width="160px"></asp:TextBox></td>
                <td class="auto-style6">
                    <asp:RequiredFieldValidator ID="rfvFName" runat="server" ControlToValidate="txtFName" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style4">Last Name:</td>
                <td class="auto-style6"><asp:TextBox ID="txtLName" runat="server"></asp:TextBox></td>
                <td class="auto-style6">
                    <asp:RequiredFieldValidator ID="rfvlName" runat="server" ControlToValidate="txtLName" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style4">Date of Birth:</td>
                <td class="auto-style6"><asp:TextBox ID="txtDOB" runat="server" TextMode="Date"></asp:TextBox></td>
                <td class="auto-style6">
                    <asp:RequiredFieldValidator ID="rfvDOB" runat="server" ControlToValidate="txtDOB" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style4">Gender:</td>
                <td class="auto-style6">
                    <asp:DropDownList ID="ddlGender" runat="server">
                        <asp:ListItem>-Select-</asp:ListItem>
                        <asp:ListItem>Male</asp:ListItem>
                        <asp:ListItem>Female</asp:ListItem>
                    </asp:DropDownList>
                </td>
                <td class="auto-style6">
                    &nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style4">Email:</td>
                <td class="auto-style6"><asp:TextBox ID="txtEmail" runat="server" TextMode="Email"></asp:TextBox></td>
                <td class="auto-style6">
                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style4">Phone Number:</td>
                <td class="auto-style6"><asp:TextBox ID="txtPhoneNo" runat="server" TextMode="Phone"></asp:TextBox></td>
                <td class="auto-style6">
                    <asp:RequiredFieldValidator ID="rfvPhoneNo" runat="server" ControlToValidate="txtPhoneNo" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style4">Qualification:</td>
                <td class="auto-style6"><asp:TextBox ID="txtQualification" runat="server"></asp:TextBox></td>
                <td class="auto-style6">
                    <asp:RequiredFieldValidator ID="rfvQualification" runat="server" ControlToValidate="txtQualification" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style4">Field to Study:</td>
                <td class="auto-style6"><asp:TextBox ID="txtFieldToStudy" runat="server"></asp:TextBox></td>
                <td class="auto-style6">
                    <asp:RequiredFieldValidator ID="rfvFieldtoStudy" runat="server" ControlToValidate="txtFieldToStudy" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style4">Created Date:</td>
                <td class="auto-style6"><asp:TextBox ID="txtCreatedDate" runat="server" TextMode="Date"></asp:TextBox></td>
                <td class="auto-style6">
                    <asp:RequiredFieldValidator ID="rfv" runat="server" ControlToValidate="txtCreatedDate" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td colspan="2" class="auto-style5">
                    <asp:Button ID="btnSubmit" runat="server" Text="Submit" OnClick="btnSubmit_Click" />
                </td>
                <td class="auto-style5">
                    &nbsp;</td>
            </tr>
        </table>
    </form>

</asp:Content>
