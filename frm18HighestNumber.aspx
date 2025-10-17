<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frm18HighestNumber.aspx.cs" Inherits="MyWebApp1.frmHighestNumber" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 30%;
        }
        .auto-style2 {
            text-align: center;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <table class="auto-style1">
        <tr>
            <td class="auto-style2" colspan="2">Highest Number</td>
        </tr>
        <tr>
            <td>First Number</td>
            <td>
                <asp:TextBox ID="txtFirstNumber" runat="server"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td>Second Number</td>
            <td>
                <asp:TextBox ID="txtSecondNumber" runat="server"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td>Third Number</td>
            <td>
                <asp:TextBox ID="txtThirdNumber" runat="server"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td>total</td>
            <td>
                <asp:Label ID="lblTotal" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td>message</td>
            <td>
                <asp:Label ID="lblmessage" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style2" colspan="2">
                <asp:Button ID="Check" runat="server" OnClick="Check_Click" Text="Check" />
            </td>
        </tr>
    </table>
        <div>
        </div>
    </form>
</body>
</html>
