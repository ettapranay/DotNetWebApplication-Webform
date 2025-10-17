<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frm20Admission.aspx.cs" Inherits="MyWebApp1.frm20Admission" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 50%;
        }
        .auto-style2 {
            height: 24px;
            text-align: center;
        }
        .auto-style3 {
            text-align: center;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table class="auto-style1">
                <tr>
                    <td class="auto-style2" colspan="2">Check For Admission Eligibility </td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>Mathematics</td>
                    <td>
                        <asp:TextBox ID="txtMathematics" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>Physics</td>
                    <td>
                        <asp:TextBox ID="txtPhysics" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>Chemistry</td>
                    <td>
                        <asp:TextBox ID="txtChemistry" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>Total</td>
                    <td>
                        <asp:TextBox ID="txtTotal" runat="server"></asp:TextBox>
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
                        <asp:Button ID="btnCHECK" runat="server" EnableTheming="True" OnClick="btnCHECK_Click" Text="CHECK" />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style3" colspan="2">
                        <asp:Label ID="lblMSG" runat="server"></asp:Label>
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
