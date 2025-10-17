<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frmDropDown.aspx.cs" Inherits="MyWebApp1.frmDropDown" %>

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
        <div>
            <table class="auto-style1">
                <tr>
                    <td>DropDown</td>
                    <td>
                        <asp:DropDownList ID="ddllist" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddllist_SelectedIndexChanged">
                            <asp:ListItem>Telugu</asp:ListItem>
                            <asp:ListItem>Hindi</asp:ListItem>
                        </asp:DropDownList>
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
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td colspan="2">
                        <asp:Button ID="btnIndex" runat="server" OnClick="btnIndex_Click" Text="Index" />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                        <asp:Button ID="btnValue" runat="server" OnClick="btnValue_Click" Text="Value" />
&nbsp;&nbsp;&nbsp;&nbsp;
                        <asp:Button ID="btnItem" runat="server" OnClick="btnItem_Click" Text="Item" />
&nbsp;&nbsp;&nbsp;&nbsp;
                        <asp:Button ID="btnAdd" runat="server" OnClick="btnAdd_Click" Text="Add" />
&nbsp;&nbsp;&nbsp;&nbsp;
                        <asp:Button ID="btnClear" runat="server" OnClick="btnClear_Click" Text="Clear" />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style2" colspan="2">
                        <asp:Label ID="lblmessage" runat="server"></asp:Label>
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
