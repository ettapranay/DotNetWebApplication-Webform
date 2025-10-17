<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frmDeposit.aspx.cs" Inherits="MyWebApp1.frmDeposit" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 50%;
        }
        .auto-style2 {
            height: 148px;
            text-align: center;
        }
        .auto-style3 {
            text-align: center;
        }
        .auto-style4 {
            width: 376px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table align="center" class="auto-style1">
                <tr>
                    <td class="auto-style2" colspan="2">
                        <h1>
                            <asp:Label ID="lblDeposit" runat="server" Text="Deposit"></asp:Label>
                        </h1>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4">
                        <h4 class="auto-style3">
                            <asp:Label ID="Label1" runat="server" Text="Deposit Amount"></asp:Label>
                        </h4>
                    </td>
                    <td>
                        <asp:TextBox ID="brnDeposit" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4">&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style4">
                        <h4 class="auto-style3">
                            <asp:Label ID="lblBalance" runat="server" Text="Balance"></asp:Label>
                        </h4>
                    </td>
                    <td>
                        <asp:Label ID="lblBalanceShow" runat="server"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4">&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style4">
                        <h4 class="auto-style3">
                            <asp:Label ID="lblDate" runat="server" Text="Date"></asp:Label>
                        </h4>
                    </td>
                    <td>
                        <asp:TextBox ID="txtDate" runat="server" TextMode="DateTime"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4">&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style4">&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style3" colspan="2">
                        <asp:Button ID="btnDashboard" runat="server" Text="Dashboard" PostBackUrl="~/frmDashboard.aspx"/>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4">&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
