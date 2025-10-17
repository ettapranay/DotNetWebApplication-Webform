<%@ Page Title="" Language="C#" MasterPageFile="~/MedicineProject.Master" AutoEventWireup="true" CodeBehind="frmMedStaffDetails.aspx.cs" Inherits="MyWebApp1.WebForm16" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
    .auto-style1 {
        width: 50%;
    }
    .auto-style2 {
        text-align: center;
    }
    .auto-style3 {
        height: 26px;
    }
        .auto-style4 {
            width: 217px;
        }
        .auto-style5 {
            height: 26px;
            width: 217px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table align="center" class="auto-style1">
    <tr>
        <td colspan="4">
            <h1 class="auto-style2">Staff Details</h1>
        </td>
    </tr>
    <tr>
        <td>Staff ID</td>
        <td class="auto-style4">
            <asp:TextBox ID="txtStaffID" runat="server"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvidget" runat="server" ControlToValidate="txtStaffID" ErrorMessage="*" ForeColor="Red" ValidationGroup="get"></asp:RequiredFieldValidator>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvid" runat="server" ControlToValidate="txtStaffID" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
        <td>
            <asp:Button ID="btnGet" runat="server" Text="Get" OnClick="btnGet_Click" ValidationGroup="get" />
        </td>
    </tr>
    <tr>
        <td>Staff Name</td>
        <td class="auto-style4">
            <asp:TextBox ID="txtStaffName" runat="server" Width="159px"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvname" runat="server" ControlToValidate="txtStaffName" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>Phone</td>
        <td class="auto-style4">
            <asp:TextBox ID="txtPhone" runat="server" TextMode="Phone" MaxLength="10"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvphone" runat="server" ControlToValidate="txtPhone" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>Email</td>
        <td class="auto-style4">
            <asp:TextBox ID="txtEmail" runat="server" TextMode="Email"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvemail" runat="server" ControlToValidate="txtEmail" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>Address</td>
        <td class="auto-style4">
            <asp:TextBox ID="txtAddress" runat="server"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvadd" runat="server" ControlToValidate="txtAddress" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style3">State</td>
        <td class="auto-style5">
            <asp:TextBox ID="txtState" runat="server"></asp:TextBox>
        </td>
        <td class="auto-style3">
            <asp:RequiredFieldValidator ID="rfvstate" runat="server" ControlToValidate="txtState" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
        <td class="auto-style3"></td>
    </tr>
    <tr>
        <td>Nationality</td>
        <td class="auto-style4">
            <asp:TextBox ID="txtNationality" runat="server"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvnationality" runat="server" ControlToValidate="txtNationality" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>Gender</td>
        <td class="auto-style4">&nbsp;<asp:RadioButton ID="rbMale" runat="server" Text="Male" GroupName="gender" />
&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:RadioButton ID="rbFemale" runat="server" Text="Female" GroupName="gender" />
        </td>
        <td>
            <asp:Label ID="lblGender" runat="server" ForeColor="Red"></asp:Label>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>Pincode</td>
        <td class="auto-style4">
            <asp:TextBox ID="txtPincode" runat="server" MaxLength="6"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvid0" runat="server" ControlToValidate="txtPincode" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style3">DOB</td>
        <td class="auto-style5">
            <asp:TextBox ID="txtDOB" runat="server" TextMode="Date"></asp:TextBox>
        </td>
        <td class="auto-style3">
            <asp:RequiredFieldValidator ID="rfvdob" runat="server" ControlToValidate="txtDOB" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
        <td class="auto-style3"></td>
    </tr>
    <tr>
        <td>DOJ</td>
        <td class="auto-style4">
            <asp:TextBox ID="txtDOJ" runat="server" TextMode="Date"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvdoj" runat="server" ControlToValidate="txtDOJ" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>&nbsp;</td>
        <td class="auto-style4">&nbsp;</td>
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
            <asp:Button ID="Clear" runat="server" Text="Clear" OnClick="Clear_Click" />
        </td>
    </tr>
    <tr>
        <td class="auto-style2" colspan="4">
            <asp:Button ID="btnGetAll" runat="server" OnClick="btnGetAll_Click" Text="GetAll" ValidationGroup="getall" />
        </td>
    </tr>
    <tr>
        <td class="auto-style2" colspan="4">
            <asp:GridView ID="GridViewMS" runat="server">
            </asp:GridView>
        </td>
    </tr>
</table>
</asp:Content>
