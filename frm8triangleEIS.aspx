<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frm8triangleEIS.aspx.cs" Inherits="MyWebApp1.frm8triangleEIS" %>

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
                    <td class="auto-style2" colspan="2">Check the Triangle is Equilateral, Isosceles or Scalene. </td>
                </tr>
                <tr>
                    <td>Enter Side1:</td>
                    <td>
                        <asp:TextBox ID="txtSide1" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>Enter Side2:</td>
                    <td>
                        <asp:TextBox ID="txtSide2" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>Enter Side3:</td>
                    <td>
                        <asp:TextBox ID="txtSide3" runat="server"></asp:TextBox>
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
                    <td class="auto-style2" colspan="2">
                        <asp:Button ID="btnSUBMIT" runat="server" OnClick="btnSUBMIT_Click" Text="SUBMIT" />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style2" colspan="2">
                        <asp:Label ID="lblMSG" runat="server"></asp:Label>
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
