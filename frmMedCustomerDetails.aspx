<%@ Page Title="" Language="C#" MasterPageFile="~/MedicineProject.Master" AutoEventWireup="true" CodeBehind="frmMedCustomerDetails.aspx.cs" Inherits="MyWebApp1.WebForm17" %>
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
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table align="center" class="auto-style1">
    <tr>
        <td colspan="4">
            <h1 class="auto-style2">Customer Details</h1>
        </td>
    </tr>
    <tr>
        <td>Customer ID</td>
        <td>
            <asp:TextBox ID="txtCustomerID" runat="server"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvidget" runat="server" ControlToValidate="txtCustomerID" ErrorMessage="*" ForeColor="Red" ValidationGroup="get"></asp:RequiredFieldValidator>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvid" runat="server" ControlToValidate="txtCustomerID" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
        <td>
            <asp:Button ID="btnGet" runat="server" Text="Get" OnClick="btnGet_Click" ValidationGroup="get" />
        </td>
    </tr>
    <tr>
        <td>Customer Name</td>
        <td>
            <asp:TextBox ID="txtCustomerName" runat="server"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvcname" runat="server" ControlToValidate="txtCustomerName" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>Doctor&#39;s Name</td>
        <td>
            <asp:TextBox ID="txtDoctorName" runat="server"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvdname" runat="server" ControlToValidate="txtDoctorName" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>Age</td>
        <td>
            <asp:TextBox ID="txtAge" runat="server"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvage" runat="server" ControlToValidate="txtAge" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>Phone</td>
        <td>
            <asp:TextBox ID="txtPhone" runat="server" TextMode="Phone" MaxLength="10"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvphone" runat="server" ControlToValidate="txtPhone" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>Email</td>
        <td>
            <asp:TextBox ID="txtEmail" runat="server" TextMode="Email"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvemail" runat="server" ControlToValidate="txtEmail" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
                <td>Password</td>
                <td>
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password"></asp:TextBox>
                </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvpass" runat="server" ControlToValidate="txtPassword" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
                <td>Confirm Password</td>
                <td>
                    <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password"></asp:TextBox>
                </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvcpass" runat="server" ControlToValidate="txtConfirmPassword" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>Address</td>
        <td>
            <asp:TextBox ID="txtAddress" runat="server"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvadd" runat="server" ControlToValidate="txtAddress" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>Gender</td>
        <td>&nbsp;<asp:RadioButton ID="rbMale" runat="server" Text="Male" GroupName="gender" />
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
        <td>
            <asp:TextBox ID="txtPincode" runat="server" MaxLength="6"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="rfvpin" runat="server" ControlToValidate="txtPincode" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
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
        <td class="auto-style2" colspan="4">&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:Button ID="btnUpdate" runat="server" Text="Update" OnClick="btnUpdate_Click" />
&nbsp;&nbsp;&nbsp;
            <asp:Button ID="btnDelete" runat="server" Text="Delete" OnClick="btnDelete_Click" />
&nbsp;&nbsp;&nbsp;
            <asp:Button ID="Clear" runat="server" Text="Clear" OnClick="Clear_Click" />
        </td>
    </tr>
</table>
</asp:Content>
