<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frm7triangle.aspx.cs" Inherits="MyWebApp1.frm7triangle" %>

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
                    <td class="auto-style2" colspan="2"><strong>Check Triangle</strong></td>
                </tr>
                <tr>
                    <td>Enter Angle1:</td>
                    <td>
                        <asp:TextBox ID="txtAngle1" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>Enter Angle2:</td>
                    <td>
                        <asp:TextBox ID="txtAngle2" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>Enter Angle3:</td>
                    <td>
                        <asp:TextBox ID="txtAngle3" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>Total</td>
                    <td>
                        <asp:TextBox ID="txtTotal" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style2" colspan="2">
                        <asp:Button ID="btnCHECK" runat="server" OnClick="btnCHECK_Click" Text="CHECK" />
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
