<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frm3CalculationNumbers.aspx.cs" Inherits="MyWebApp1.frmCalculationNumbers" %>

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
            height: 115px;
        }

        .auto-style3 {
            text-align: center;
        }

        .auto-style4 {
            height: 46px;
        }

        .auto-style5 {
            height: 52px;
        }

        .auto-style6 {
            height: 54px;
        }

        .auto-style7 {
            height: 59px;
        }

        .auto-style8 {
            height: 70px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table align="center" class="auto-style1">
                <tr>
                    <td class="auto-style2" colspan="2"><strong>Calculaton of numbers</strong></td>
                </tr>
                <tr>
                    <td class="auto-style4">
                        <asp:Label ID="lblFirstNumber" runat="server" Text="FirstName"></asp:Label>
                    </td>
                    <td class="auto-style4">
                        <asp:TextBox ID="txtFirstNumber" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="LblSecondNumber" Text="Second Number" runat="server"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtSecondNumber" runat="server"></asp:TextBox>
                    </td>
                </tr>

                <tr>
                    <td class="auto-style6">
                        <asp:Label ID="LblOperationType" Text="Operation Type" runat="server"></asp:Label>
                    </td>
                    <td class="auto-style6">
                        <asp:DropDownList ID="ddlOperationType" runat="server">
                            <asp:ListItem>Addtion</asp:ListItem>
                            <asp:ListItem>Subtraction</asp:ListItem>
                            <asp:ListItem>Multiplication</asp:ListItem>
                            <asp:ListItem>Division</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style5">Result</td>
                    <td class="auto-style5">
                        <asp:Label ID="lblResult" runat="server"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style7">Message</td>
                    <td class="auto-style7">
                        <asp:Label ID="lblMessage" runat="server"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style3" colspan="2">
                        <asp:Button ID="btnCalculate" runat="server" OnClick="btnCalculate_Click" Text="Calculate" />
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
