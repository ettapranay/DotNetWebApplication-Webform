<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frm19Coordinate.aspx.cs" Inherits="MyWebApp1.frm19Coordinate" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 50%;
        }
        .auto-style2 {
            text-align: center;
        }
        .auto-style3 {
            height: 26px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table class="auto-style1">
                <tr>
                    <td class="auto-style2" colspan="2">Check Coordinate Point<br />
                    </td>
                </tr>
                <tr>
                    <td>Enter X Coordinate:</td>
                    <td>
                        <asp:TextBox ID="txtXCoordinate" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style3">Enter Y Coordinate:</td>
                    <td class="auto-style3">
                        <asp:TextBox ID="txtYCoordinate" runat="server"></asp:TextBox>
                    </td>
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
                        <asp:Label ID="lblMessage" runat="server"></asp:Label>
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
