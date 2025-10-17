<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frm6ProfitandLoss.aspx.cs" Inherits="MyWebApp1.frm6ProfitandLoss" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 40%;
        }
        .auto-style2 {
            text-align: center;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table class="auto-style1">
                <tr>
                    <td class="auto-style2" colspan="2"><strong>profit and loss on a transaction</strong></td>
                </tr>
                <tr>
                    <td>Enter Cost Amount:</td>
                    <td>
                        <asp:TextBox ID="txtCostprice" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>Enter Selling Amount:</td>
                    <td>
                        <asp:TextBox ID="txtSellingprice" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style2" colspan="2">
                        
                        <asp:Button ID="btnCheck" runat="server" OnClick="btnCheck_Click1" Text="Check" />
                        
                    </td>
                </tr>
                <tr>
                    <td colspan="2">
                        <asp:Label ID="lblMessage" runat="server"></asp:Label>
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
