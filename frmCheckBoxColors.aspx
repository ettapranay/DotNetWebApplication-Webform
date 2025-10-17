<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frmCheckBoxColors.aspx.cs" Inherits="MyWebApp1.frmCheckBoxColors" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style3 {
            width: 49%;
        }
        .auto-style4 {
            width: 5px;
        }
    </style>
</head>
<body style="width: 562px">
    <form id="form1" runat="server">
        <table class="auto-style1">
            <tr>
                <td colspan="2">Check Colors</td>
            </tr>
            <tr>
                <td class="auto-style3">
                    <asp:CheckBox ID="chkRed" runat="server" Text="RED" ValidationGroup="color" />
&nbsp;&nbsp;&nbsp;
                    <asp:CheckBox ID="chkGreen" runat="server" Text="Green" ValidationGroup="color" />
&nbsp;
                    <asp:CheckBox ID="chkBlue" runat="server" Text="Blue" ValidationGroup="color" />
                </td>
                <td class="auto-style4">&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style4">&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style3">
                    <asp:Button ID="btnSelect" runat="server" OnClick="btnSelect_Click" Text="Select" />
                </td>
                <td class="auto-style4">&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style4">&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style3">
                    <asp:Label ID="lblmessage" runat="server"></asp:Label>
                </td>
                <td class="auto-style4">&nbsp;</td>
            </tr>
        </table>
        <div>
        </div>
    </form>
</body>
</html>
