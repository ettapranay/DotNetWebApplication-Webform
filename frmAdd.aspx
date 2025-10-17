<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frmAdd.aspx.cs" Inherits="MyWebApp1.frmAdd" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            width: 717px;
        }
        .auto-style3 {
            text-align: center;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <table class="auto-style1">
            <tr>
                <td class="auto-style2">First Number</td>
                <td>
                    <asp:TextBox ID="TxtFirstNumber" runat="server"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style2">Second Number</td>
                <td>
                    <asp:TextBox ID="TxtSecondNumber" runat="server"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style2">Total</td>
                <td>
                    <asp:TextBox ID="TxtTotal" runat="server" ></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style2">&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style2">&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style3" colspan="2">
                    <asp:button ID="btnAdd" runat="server" Text="Add" OnClick="btnAdd_Click" style="height: 29px"></asp:button>
                </td>
            </tr>
        </table>
        <div>
        </div>
    </form>
</body>
</html>
