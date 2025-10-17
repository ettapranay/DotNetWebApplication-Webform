<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frmvalidationform.aspx.cs" Inherits="MyWebApp1.frmvalidationform" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 50%;
        }
        .auto-style2 {
            width: 487px;
        }
        .auto-style3 {
            width: 48px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <table class="auto-style1">
            <tr>
                <td>&nbsp;</td>
                <td class="auto-style2">&nbsp;</td>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style3">&nbsp;</td>
            </tr>
            <tr>
                <td>
                    <asp:Label ID="Label1" runat="server" Text="Name"></asp:Label>
                </td>
                <td class="auto-style2">
                    <asp:TextBox ID="txtName" runat="server"></asp:TextBox>
                </td>
                <td class="auto-style3">
                    <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
                <td class="auto-style3">
                    &nbsp;</td>
                <td class="auto-style3">
                    &nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="auto-style2">&nbsp;</td>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style3">&nbsp;</td>
            </tr>
            <tr>
                <td>Telugu</td>
                <td class="auto-style2">
                    <asp:TextBox ID="txtTelugu" runat="server"></asp:TextBox>
                </td>
                <td class="auto-style3">
                    <asp:RequiredFieldValidator ID="rfvtelugu" runat="server" ControlToValidate="txtTelugu" ErrorMessage="Enter Telugu marks" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
                <td class="auto-style3">
                    <asp:RangeValidator ID="rvTelugu" runat="server" ControlToValidate="txtTelugu" ErrorMessage="out of range:0-100" ForeColor="Red" MaximumValue="100" MinimumValue="0" Type="Integer"></asp:RangeValidator>
                </td>
                <td class="auto-style3">&nbsp;</td>
            </tr>
            <tr>
                <td>Telugu</td>
                <td class="auto-style2">
                    <asp:TextBox ID="txtTelugu2" runat="server"></asp:TextBox>
                </td>
                <td class="auto-style3">
                    <asp:RequiredFieldValidator ID="rfvtelugu2" runat="server" ControlToValidate="txtTelugu2" ErrorMessage="Enter Telugu2 marks" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
                <td class="auto-style3">
                    <asp:CompareValidator ID="cfvtelugu2" runat="server" ControlToCompare="txtTelugu" ControlToValidate="txtTelugu2" ErrorMessage="Should be same" ForeColor="Red" Type="Integer"></asp:CompareValidator>
                </td>
                <td class="auto-style3">
                    <asp:RangeValidator ID="rvtelugu2" runat="server" ControlToValidate="txtTelugu2" ErrorMessage="out of range:50-500" ForeColor="Red" MaximumValue="500" MinimumValue="50" Type="Integer"></asp:RangeValidator>
                </td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="auto-style2">
                    <asp:Button ID="btnsubmit" runat="server" Text="submit" />
                </td>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style3">&nbsp;</td>
            </tr>
        </table>
        <div>
        </div>
    </form>
</body>
</html>
