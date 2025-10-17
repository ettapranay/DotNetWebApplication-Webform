<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frmMedRegistrationPage.aspx.cs" Inherits="MyWebApp1.frmMedRegistrationPage" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Registration</title>
    <style type="text/css">
        /* Container for centering the form */
        .auto-style1 {
            width: 60%;
            margin: 0 auto;
            padding: 20px;
            border: 1px solid #ddd;
            border-radius: 10px;
            background-color: #f9f9f9;
        }

        /* Center the text */
        .auto-style2 {
            text-align: center;
        }

        /* Set the height for the table cells */
        .auto-style3 {
            height: 29px;
        }

        /* Heading styling */
        h1.auto-style2 {
            font-family: Arial, sans-serif;
            color: #007BFF;
            font-size: 32px;
            margin-bottom: 20px;
        }

        /* Input field styles */
        input[type="text"], input[type="email"], input[type="password"], input[type="phone"], input[type="radio"] {
            width: 100%;
            padding: 8px;
            font-size: 14px;
            border: 1px solid #ccc;
            border-radius: 4px;
            margin-top: 5px;
            margin-bottom: 10px;
        }

        /* Styling for buttons */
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

        /* Label styling */
        label {
            font-family: Arial, sans-serif;
            font-size: 16px;
            margin-bottom: 5px;
            color: #333;
        }

        /* Error message styling */
        .error-message {
            color: red;
            font-size: 12px;
            margin-top: 5px;
        }

        /* Row styling for gender radio buttons */
        .gender-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        /* Styling for "Go to Login" button */
        #btnLogin {
            background-color: #28a745;
            padding: 10px 20px;
        }

        #btnLogin:hover {
            background-color: #218838;
        }

        /* Styling for empty cells */
        td {
            padding: 10px;
        }

        /* For better spacing */
        .spacer {
            height: 20px;
        }

    </style>
</head>
<body>
    <form id="form1" runat="server">
        <table align="center" class="auto-style1">
            <tr>
                <td colspan="4">
                    <h1 class="auto-style2">Registration</h1>
                </td>
            </tr>
            <tr>
                <td>Registration ID</td>
                <td>
                    <asp:TextBox ID="txtRegisterID" runat="server"></asp:TextBox>
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="rfvid" runat="server" ControlToValidate="txtRegisterID" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
                <td>
                    <asp:RegularExpressionValidator ID="reid" runat="server" ControlToValidate="txtRegisterID" ErrorMessage="Invalid Id" ForeColor="Red" ValidationExpression="^[A-Za-z0-9]+$"></asp:RegularExpressionValidator>
                </td>
            </tr>
            <tr>
                <td>Customer Name</td>
                <td>
                    <asp:TextBox ID="txtCustomerName" runat="server"></asp:TextBox>
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="rfvcn" runat="server" ControlToValidate="txtCustomerName" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
                <td>
                    <asp:RegularExpressionValidator ID="reCName" runat="server" ControlToValidate="txtCustomerName" ErrorMessage="Invalid chars in the Customer Name" ForeColor="Red" ValidationExpression="^[A-Z a-z]+$"></asp:RegularExpressionValidator>
                </td>
            </tr>
            <tr>
                <td>Doctor&#39;s Name</td>
                <td>
                    <asp:TextBox ID="txtDoctorName" runat="server"></asp:TextBox>
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="rfvdn" runat="server" ControlToValidate="txtDoctorName" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
                <td>
                    <asp:RegularExpressionValidator ID="reFirstName" runat="server" ControlToValidate="txtDoctorName" ErrorMessage="Invalid chars in the DoctorsName" ForeColor="Red" ValidationExpression="^[A-Z a-z]+$"></asp:RegularExpressionValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style3">Age</td>
                <td class="auto-style3">
                    <asp:TextBox ID="txtAge" runat="server"></asp:TextBox>
                </td>
                <td class="auto-style3">
                    <asp:RequiredFieldValidator ID="rfvage" runat="server" ControlToValidate="txtAge" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
                <td class="auto-style3">
                    <asp:RegularExpressionValidator ID="reAge" runat="server" ControlToValidate="txtAge" ErrorMessage="Enter Only Numbers" ForeColor="Red" ValidationExpression="^[0-9]+$"></asp:RegularExpressionValidator>
                </td>
            </tr>
            <tr>
                <td>Phone</td>
                <td>
                    <asp:TextBox ID="txtPhone" runat="server" TextMode="Phone" MaxLength="10"></asp:TextBox>
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="rfvphone" runat="server" ControlToValidate="txtPhone" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
                <td>
                    <asp:RegularExpressionValidator ID="rePhone" runat="server" ControlToValidate="txtPhone" ErrorMessage="Enter Only Numbers" ForeColor="Red" ValidationExpression="^[0-9]+$"></asp:RegularExpressionValidator>
                </td>
            </tr>
            <tr>
                <td>Email</td>
                <td>
                    <asp:TextBox ID="txtEmail" runat="server" TextMode="Email"></asp:TextBox>
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="rfvemail" runat="server" ControlToValidate="txtEmail" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
                <td>
                    <asp:RegularExpressionValidator ID="reEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Invalid chars in the Email" ForeColor="Red" ValidationExpression="^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"></asp:RegularExpressionValidator>
                </td>
            </tr>
            <tr>
                <td>Password</td>
                <td>
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password"></asp:TextBox>
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="rfvp" runat="server" ControlToValidate="txtPassword" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>Confirm Password</td>
                <td>
                    <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password"></asp:TextBox>
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="rfvc" runat="server" ControlToValidate="txtConfirmPassword" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>Address</td>
                <td>
                    <asp:TextBox ID="txtAddress" runat="server"></asp:TextBox>
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="rfvadd" runat="server" ControlToValidate="txtAddress" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
                <td>
                    <asp:RegularExpressionValidator ID="reAddress" runat="server" ControlToValidate="txtAddress" ErrorMessage="Invalid chars in the Address" ForeColor="Red" ValidationExpression="^[-A-Z a-z0-9,:/.]+$"></asp:RegularExpressionValidator>
                </td>
            </tr>
            <tr>
                <td>Gender</td>
                <td class="gender-row">
                    <asp:RadioButton ID="rbMale" runat="server" Text="Male" GroupName="gender" />
                    <asp:RadioButton ID="rbFemale" runat="server" Text="Female" GroupName="gender" />
                </td>
                <td>
                    <asp:Label ID="lblGender" runat="server" ForeColor="Red"></asp:Label>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>Pincode</td>
                <td>
                    <asp:TextBox ID="txtPincode" runat="server" MaxLength="6"></asp:TextBox>
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="rfvid0" runat="server" ControlToValidate="txtPincode" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
                <td>
                    <asp:RegularExpressionValidator ID="rePincode" runat="server" ControlToValidate="txtPincode" ErrorMessage="Enter Only Numbers" ForeColor="Red" ValidationExpression="^[0-9]+$"></asp:RegularExpressionValidator>
                </td>
            </tr>
            <tr class="spacer">
                <td>&nbsp;</td>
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
                    <asp:Button ID="btnSubmit" runat="server" Text="Submit" OnClick="btnSubmit_Click" />
                </td>
            </tr>
            <tr>
                <td class="auto-style2" colspan="4">
                    <asp:Button ID="btnLogin" runat="server" Text="Go to Login" OnClick="btnLogin_Click" ValidationGroup="login" />
                </td>
            </tr>
        </table>
    </form>
</body>
</html>