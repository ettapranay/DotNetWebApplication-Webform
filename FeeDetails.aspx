<%@ Page Title="" Language="C#" MasterPageFile="~/StudentProfile.Master" AutoEventWireup="true" CodeBehind="FeeDetails.aspx.cs" Inherits="MyWebApp1.WebForm6" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 358px;
            text-align: left;
        }
    .auto-style3 {
        text-align: left;
    }
    .auto-style4 {
        width: 202px;
        text-align: left;
    }
    .auto-style5 {
        text-align: center;
    }
        .auto-style6 {
            width: 445px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


<!DOCTYPE html>



        <h2>&nbsp;</h2>
        <table align="center" class="auto-style6">
            <tr>
                <td class="auto-style3" colspan="2">
                    <h1 class="auto-style5">Fee Payments</h1>
                    <p class="auto-style3">
                        &nbsp;</p>
                </td>
            </tr>
            <tr>
                <td class="auto-style4">&nbsp;</td>
                <td class="auto-style1">&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style4">Application ID:</td>
                <td class="auto-style1"><asp:TextBox ID="txtApplicationID" runat="server"></asp:TextBox></td>
            </tr>
            <tr>
                <td class="auto-style4">Course Name:</td>
                <td class="auto-style1">
                    <asp:DropDownList ID="ddlcourse" runat="server">
                        <asp:ListItem>-Select-</asp:ListItem>
                        <asp:ListItem>MPC</asp:ListItem>
                        <asp:ListItem>BIPC</asp:ListItem>
                    </asp:DropDownList>
                </td>
            </tr>
            <tr>
                <td class="auto-style4">Fee Amount:</td>
                <td class="auto-style1">
                    <asp:Label ID="lblfee" runat="server"></asp:Label>
                </td>
            </tr>
            <tr>
                <td class="auto-style4">Payment Mode:</td>
                <td class="auto-style1">
                    <asp:RadioButton ID="rbPhonePe" runat="server" GroupName="payment" Text="Phonepe" />
                    <asp:RadioButton ID="rbGooglePay" runat="server" GroupName="payment" Text="Google Pay" />
                    <asp:RadioButton ID="rbCash" runat="server" GroupName="payment" Text="Cash" />
                </td>
            </tr>
            <tr>
                <td class="auto-style4">Payment Date:</td>
                <td class="auto-style1"><asp:TextBox ID="txtPaymentDate" runat="server" TextMode="Date"></asp:TextBox></td>
            </tr>
            <tr>
                <td class="auto-style4">Transaction ID:</td>
                <td class="auto-style1"><asp:TextBox ID="txtTransactionID" runat="server"></asp:TextBox></td>
            </tr>
            <tr>
                <td class="auto-style4">Discount Applied:</td>
                <td class="auto-style1"><asp:TextBox ID="txtDiscountApplied" runat="server"></asp:TextBox></td>
            </tr>
            <tr>
                <td class="auto-style4">Discount Amount:</td>
                <td class="auto-style1"><asp:TextBox ID="txtDiscountAmount" runat="server"></asp:TextBox></td>
            </tr>
            <tr>
                <td class="auto-style4">Total Amount Paid:</td>
                <td class="auto-style1"><asp:TextBox ID="txtTotalPaid" runat="server"></asp:TextBox></td>
            </tr>
            <tr>
                <td class="auto-style4">Balance Amount:</td>
                <td class="auto-style1"><asp:TextBox ID="txtBalanceAmount" runat="server"></asp:TextBox></td>
            </tr>
            <tr>
                <td class="auto-style4">Notes:</td>
                <td class="auto-style1">
                    <asp:TextBox ID="txtNotes" runat="server"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style4">&nbsp;</td>
                <td class="auto-style1">
                    &nbsp;</td>
            </tr>
            <tr>
                <td colspan="2" class="auto-style5">
                    <asp:Button ID="btnSubmit" runat="server" Text="Submit" OnClick="btnSubmit_Click" />
                </td>
            </tr>
        </table>

</asp:Content>
