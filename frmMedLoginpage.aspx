<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frmMedLoginpage.aspx.cs" Inherits="MyWebApp1.frmMedLoginpage" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login to MedTablet</title>
    <style type="text/css">
        /* Centering the form container */
        .auto-style1 {
            width: 50%;
            margin: 0 auto;
            padding: 20px;
            border: 1px solid #ddd;
            border-radius: 10px;
            background-color: #f9f9f9;
        }

        /* Center-align text */
        .auto-style2 {
            text-align: center;
        }

        /* Define width for input fields */
        .auto-style3 {
            width: 326px;
        }

        /* Add styling for the login heading */
        h1.auto-style2 {
            color: #007BFF;
            font-family: Arial, sans-serif;
            font-size: 32px;
            margin-bottom: 20px;
        }

        /* Label Styling */
        h4 {
            color: #333;
            font-family: Arial, sans-serif;
            font-size: 16px;
            margin-bottom: 5px;
        }

        /* Add some space between input fields */
        .auto-style3, .auto-style2 {
            margin-bottom: 15px;
        }

        /* Style buttons */
        asp\:Button {
            background-color: #007BFF;
            color: white;
            font-size: 16px;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            width: 200px;
        }

        asp\:Button:hover {
            background-color: #0056b3;
        }

        /* Style the error messages */
        .error-message {
            color: red;
            font-size: 12px;
            margin-top: 5px;
        }

        /* Register button text styling */
        h4 {
            font-size: 16px;
        }

        /* Margin styling for the 'New User' section */
        h4 span {
            font-size: 14px;
            color: #007BFF;
            cursor: pointer;
        }

        /* Add spacing below the form */
        .auto-style2 {
            margin-top: 20px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table align="center" class="auto-style1">
                <tr>
                    <td colspan="4">
                        <h1 class="auto-style2">Login to MedTablet</h1>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style3">
                        <h4>Email</h4>
                    </td>
                    <td>
                        <asp:TextBox ID="txtEmail" runat="server" TextMode="Email"></asp:TextBox>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="rfvemail" runat="server" ControlToValidate="txtEmail" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style3">
                        <h4>Password</h4>
                    </td>
                    <td>
                        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password"></asp:TextBox>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="rfvpassword" runat="server" ControlToValidate="txtPassword" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style3">&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style2" colspan="4">
                        <asp:Label ID="lblMessage" runat="server"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style2" colspan="4">
                        <asp:Button ID="btnLogin" runat="server" Text="Login" OnClick="btnLogin_Click" />
                        <br />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style2" colspan="4">
                        <h4>New User? <asp:Button ID="btnRegister" runat="server" Text="Register" OnClick="btnRegister_Click" ValidationGroup="register" />
                        </h4>
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
