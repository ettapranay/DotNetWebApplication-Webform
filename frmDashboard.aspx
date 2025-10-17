<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frmDashboard.aspx.cs" Inherits="MyWebApp1.frmDashboard" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 50%;
        }
        .auto-style2 {
            height: 166px;
        }
        .auto-style3 {
            text-align: center;
        }
        .auto-style4 {
            color: #3366FF;
            background-color: #FFFFFF;
        }
        .auto-style5 {
            background-color: #FF3300;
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
                            <asp:Label ID="Label1" runat="server" CssClass="auto-style4" Text="Welcome to SBI BANK"></asp:Label>
                            &nbsp;
                            <asp:Image ID="Image1" runat="server" src="https://upload.wikimedia.org/wikipedia/commons/thumb/c/cc/SBI-logo.svg/750px-SBI-logo.svg.png" Height="33px" Width="57px" />
                        </h1>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style3" colspan="2">
                        <asp:Label ID="lblMessage" runat="server"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style3" colspan="2">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style3" colspan="2">
                        <asp:Button ID="btnwithDrawMoney" runat="server" Text="Withdraw" PostBackUrl="~/frmWithDraw.aspx" OnClick="btnwithDrawMoney_Click" />
                    </td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style3" colspan="2">
                        <asp:Button ID="btnCheckBalance" runat="server" Text="Check Balance" PostBackUrl="~/frmCheckbalance.aspx"/>
                    </td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style3" colspan="2">
                        <asp:Button ID="btnDepoistMoney" runat="server" Text="Deposit" PostBackUrl="~/frmDeposit.aspx"/>
                    </td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style3" colspan="2">
                        <asp:Button ID="btnLogout" runat="server" CssClass="auto-style5" Text="Logout" PostBackUrl="~/frmUserDetails.aspx"/>
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
