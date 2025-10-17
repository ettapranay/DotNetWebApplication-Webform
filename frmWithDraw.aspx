<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frmWithDraw.aspx.cs" Inherits="MyWebApp1.frmWithDraw" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 50%;
        }
        .auto-style2 {
            height: 208px;
        }
        .auto-style3 {
            text-align: center;
        }
        .auto-style4 {
            width: 387px;
        }
        .auto-style5 {
            width: 387px;
            text-align: center;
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
                            <asp:Label ID="lblWithDraw" runat="server" Text="WithDraw"></asp:Label>
                        </h1>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style5">
                        <h4>
                            <asp:Label ID="lblAmount" runat="server" Text="Amount"></asp:Label>
                        </h4>
                    </td>
                    <td>
                        <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4">&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style5">
                        <h4>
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
                    <td class="auto-style5">
                        <h4>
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
                    <td class="auto-style4">&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style3" colspan="2">
                        <h1>
                            <asp:Button ID="btnDashBoard" runat="server" Text="DashBoard" PostBackUrl="~/frmDashboard.aspx"/>
                        </h1>
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
