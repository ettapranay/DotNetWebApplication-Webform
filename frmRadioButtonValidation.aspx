<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frmRadioButtonValidation.aspx.cs" Inherits="MyWebApp1.frmRadioButtonValidation" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 51%;
        }
        .auto-style2 {
            height: 129px;
        }
        .auto-style3 {
            text-align: center;
        }
        .auto-style4 {
            text-align: left;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table align="center" class="auto-style1">
                <tr>
                    <td class="auto-style2" colspan="2">
                        <h1 class="auto-style3">
                            <asp:Label ID="Label1" runat="server" Text="Customer Feedback From"></asp:Label>
                        </h1>
                    </td>
                    <td class="auto-style2"></td>
                </tr>
                <tr>
                    <td>
                        <h4 class="auto-style4">
                            <asp:Label ID="Label2" runat="server" Text="Customer Name"></asp:Label>
                        </h4>
                    </td>
                    <td>
                        <asp:TextBox ID="txtCustomerName" runat="server"></asp:TextBox>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>
                        <h4>
                            <asp:Label ID="Label3" runat="server" Text="Email"></asp:Label>
                        </h4>
                    </td>
                    <td>
                        <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>
                        <h4>
                            <asp:Label ID="Label4" runat="server" Text="Phone Number"></asp:Label>
                        </h4>
                    </td>
                    <td>
                        <asp:TextBox ID="txtPhoneNumber" runat="server"></asp:TextBox>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>
                        <h4>
                            <asp:Label ID="Label6" runat="server" Text="Branch"></asp:Label>
                        </h4>
                    </td>
                    <td>
                        <asp:DropDownList ID="ddlbranch" runat="server" OnSelectedIndexChanged="ddlbranch_SelectedIndexChanged">
                            <asp:ListItem>AutoNagar</asp:ListItem>
                            <asp:ListItem>L.B.Nagar</asp:ListItem>
                            <asp:ListItem>B.N.Reddy</asp:ListItem>
                            <asp:ListItem>Nagole</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>
                        <h4>
                            <asp:Label ID="Label9" runat="server" Text="Date of Service"></asp:Label>
                        </h4>
                    </td>
                    <td>
                        <asp:TextBox ID="txtdate" runat="server" TextMode="DateTime"></asp:TextBox>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>
                        <h4>
                            <asp:Label ID="Label5" runat="server" Text="Was our Staff Friendly and counteous?"></asp:Label>
                        </h4>
                    </td>
                    <td class="auto-style4">
                        <asp:RadioButtonList ID="RadioButtonList1" runat="server">
                            <asp:ListItem>Excellent</asp:ListItem>
                            <asp:ListItem>Good</asp:ListItem>
                            <asp:ListItem>Fair</asp:ListItem>
                            <asp:ListItem>poor</asp:ListItem>
                        </asp:RadioButtonList>
                    </td>
                    <td class="auto-style4">&nbsp;</td>
                </tr>
                <tr>
                    <td>
                        <h4>
                            <asp:Label ID="Label7" runat="server" Text="Please rate the exterior cleanliness of your vehicle?"></asp:Label>
                        </h4>
                    </td>
                    <td>
                        <asp:RadioButtonList ID="RadioButtonList2" runat="server">
                            <asp:ListItem>Excellent</asp:ListItem>
                            <asp:ListItem>Good</asp:ListItem>
                            <asp:ListItem>Fair</asp:ListItem>
                            <asp:ListItem>poor</asp:ListItem>
                        </asp:RadioButtonList>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>
                        <h4>
                            <asp:Label ID="Label8" runat="server" Text="If service provided,please rate the interior cleanliness of your vechicle?"></asp:Label>
                        </h4>
                    </td>
                    <td>
                        <asp:RadioButtonList ID="RadioButtonList3" runat="server">
                            <asp:ListItem>Excellent</asp:ListItem>
                            <asp:ListItem>Good</asp:ListItem>
                            <asp:ListItem>Fair</asp:ListItem>
                            <asp:ListItem>poor</asp:ListItem>
                        </asp:RadioButtonList>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style3" colspan="2">
                        <asp:Button ID="btnsubmit" runat="server" Text="Submit" />
                    </td>
                    <td class="auto-style3">&nbsp;</td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
