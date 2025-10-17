<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frmStudents.aspx.cs" Inherits="MyWebApp1.frmStudents" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 79%;
            background-color: #CCFFFF;
            height: 415px;
        }
        .auto-style3 {
            color: #FF0000;
            text-align: center;
            font-size: large;
        }
        .auto-style4 {
            width: 268px;
        }
        .auto-style5 {
            width: 231px;
        }
        .auto-style6 {
            text-align: center;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
        </div>
        <table class="auto-style1">
            <tr>
                <td class="auto-style3" colspan="4">Profile</td>
            </tr>
            <tr>
                <td class="auto-style5">First Name:</td>
                <td class="auto-style4">
                    <asp:TextBox ID="txtFirstName" runat="server"></asp:TextBox>
                </td>
                <td>
                    Last Name:</td>
                <td>
                    <asp:TextBox ID="TxtLastName" runat="server"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style5">Nationality</td>
                <td class="auto-style4">
                    <asp:DropDownList ID="DropDownList2" runat="server">
                        <asp:ListItem>Indian</asp:ListItem>
                        <asp:ListItem>American</asp:ListItem>
                        <asp:ListItem>Austrlia</asp:ListItem>
                        <asp:ListItem>Japan</asp:ListItem>
                    </asp:DropDownList>
                </td>
                <td>
                    Email</td>
                <td>
                    <asp:TextBox ID="TxtEmail" runat="server" TextMode="Email"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style5">Phone No</td>
                <td class="auto-style4">
                    <asp:TextBox ID="TxtPhoneNo" runat="server" MaxLength="10" TextMode="Phone"></asp:TextBox>
                </td>
                <td>
                    AadharNo</td>
                <td>
                    <asp:TextBox ID="TxtAadharNo" runat="server" TextMode="Number"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style5">DOB:</td>
                <td class="auto-style4">
                    <asp:TextBox ID="TxtDob" runat="server" TextMode="Date"></asp:TextBox>
                </td>
                <td>
                    State</td>
                <td>
                    <asp:TextBox ID="TxtState" runat="server"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style5">Gender</td>
                <td class="auto-style4">
                    <asp:RadioButton ID="rdrMale" runat="server" GroupName="Gender" Text="Male" />
&nbsp;<asp:RadioButton ID="rdrFemale" runat="server" GroupName="Gender" Text="Female" />
                    <asp:RadioButton ID="rdrOthers" runat="server" GroupName="Gender" Text="Others" />
                </td>
                <td>
                    City</td>
                <td>
                    <asp:TextBox ID="TxtCity" runat="server"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style5">Martial Status</td>
                <td class="auto-style4">
                    <asp:RadioButtonList ID="RadioButtonList1" runat="server" OnSelectedIndexChanged="RadioButtonList1_SelectedIndexChanged" Width="219px">
                        <asp:ListItem>Single</asp:ListItem>
                        <asp:ListItem>Married</asp:ListItem>
                    </asp:RadioButtonList>
                </td>
            </tr>
            <tr>
                <td class="auto-style5">Address</td>
                <td class="auto-style4">
                    <asp:TextBox ID="TxtAddress" runat="server"></asp:TextBox>
                </td>
                <td>
                    Pincode</td>
                <td>
                    <asp:TextBox ID="TxtPincode" runat="server" MaxLength="6" TextMode="Number"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style5">Father Name</td>
                <td class="auto-style4">
                    <asp:TextBox ID="TxtFatherName" runat="server"></asp:TextBox>
                </td>
                <td>
                    Mother Name</td>
                <td>
                    <asp:TextBox ID="TxtMotherName" runat="server"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style5">Designation</td>
                <td class="auto-style4">
                    <asp:TextBox ID="TxtDesignationFather" runat="server"></asp:TextBox>
                </td>
                <td>
                    Designation</td>
                <td>
                    <asp:TextBox ID="TxtDesignationMother" runat="server"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style5">PhoneNo</td>
                <td class="auto-style4">
                    <asp:TextBox ID="TxtPhoneNoFather" runat="server" MaxLength="10" TextMode="Phone"></asp:TextBox>
                </td>
                <td>
                    PhoneNo</td>
                <td>
                    <asp:TextBox ID="TxtPhoneNoMother" runat="server" MaxLength="10" TextMode="Phone"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style5">&nbsp;</td>
                <td class="auto-style4">
                    &nbsp;</td>
                <td>
                    &nbsp;</td>
                <td>
                    &nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style5">&nbsp;</td>
                <td class="auto-style4">
                    &nbsp;</td>
                <td>
                    &nbsp;</td>
                <td>
                    &nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style6" colspan="4">
                    <asp:Button ID="Submit" runat="server" Text="Submit" />
                </td>
            </tr>
        </table>
    </form>
</body>
</html>
