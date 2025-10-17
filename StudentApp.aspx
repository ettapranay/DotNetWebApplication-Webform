<%@ Page Title="" Language="C#" MasterPageFile="~/StudentProfile.Master" AutoEventWireup="true" CodeBehind="StudentApp.aspx.cs" Inherits="MyWebApp1.WebForm5" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">

        .auto-style1 {
            width: 942px;
        }
        .auto-style3 {
            text-align: center;
        }
        .auto-style2 {
            width: 355px;
        }
        </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="margin: auto;" class="auto-style1">
        <h1 class="auto-style3">Student Application Form</h1>
        <p class="auto-style3">
            &nbsp;</p>
        <table>
            <tr>
                <td class="auto-style2">
                    <h4>ID:</h4>
                </td>
                <td>
                    <asp:TextBox ID="txtID" runat="server"></asp:TextBox>
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="rfvid" runat="server" ControlToValidate="txtID" ErrorMessage="*" ForeColor="Red" ValidationGroup="Submit"></asp:RequiredFieldValidator>
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="rfvid0" runat="server" ControlToValidate="txtID" ErrorMessage="*" ForeColor="Red" ValidationGroup="Get"></asp:RequiredFieldValidator>
                </td>
                <td>
                    <asp:RegularExpressionValidator ID="reid" runat="server" ControlToValidate="txtID" ErrorMessage="Invalid Id" ForeColor="Red" ValidationExpression="^[A-Za-z0-9]+$"></asp:RegularExpressionValidator>
                &nbsp;<asp:Button ID="btnGet" runat="server" OnClick="btnGet_Click" Text="Get" ValidationGroup="Get" />
                </td>
            </tr>
            <tr>
                <td class="auto-style2">
                    <h4>First Name:</h4>
                </td>
                <td>
                    <asp:TextBox ID="txtFirstName" runat="server"></asp:TextBox>
                </td>
                <td id="rfvFirstName0">
                    <asp:RequiredFieldValidator ID="rfvFirstName" runat="server" ControlToValidate="txtFirstName" ErrorMessage="*" ForeColor="Red" ValidationGroup="Submit"></asp:RequiredFieldValidator>
                </td>
                <td id="rfvFirstName1">
                    &nbsp;</td>
                <td id="rfvFirstName1">
                    <asp:RegularExpressionValidator ID="reFirstName" runat="server" ControlToValidate="txtFirstName" ErrorMessage="Invalid chars in the FirstName" ForeColor="Red" ValidationExpression="^[A-Z a-z]+$"></asp:RegularExpressionValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style2">
                    <h4>Last Name:</h4>
                </td>
                <td>
                    <asp:TextBox ID="txtLastName" runat="server"></asp:TextBox>
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="rfvlastName" runat="server" ErrorMessage="*" ForeColor="Red" ControlToValidate="txtLastName" ValidationGroup="Submit"></asp:RequiredFieldValidator>
                </td>
                <td>
                    &nbsp;</td>
                <td>
                    <asp:RegularExpressionValidator ID="reLastName" runat="server" ControlToValidate="txtLastName" ErrorMessage="Invalid chars in the LastName" ForeColor="Red" ValidationExpression="^[A-Z a-z]+$"></asp:RegularExpressionValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style2">
                    <h4>DOB:</h4>
                </td>
                <td>
                    <asp:TextBox ID="txtDOB" runat="server" TextMode="Date"></asp:TextBox>
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="rfvDOB" runat="server" ControlToValidate="txtDOB" ErrorMessage="*" ForeColor="Red" ValidationGroup="Submit"></asp:RequiredFieldValidator>
                </td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style2">
                    <h4>Gender:</h4>
                </td>
                <td>
                    <asp:RadioButton ID="rdbMale" Text="Male" GroupName="Gender" runat="server" />
                    <asp:RadioButton ID="rdbFemale" Text="Female" GroupName="Gender" runat="server" />
                </td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
                <td>
                    <asp:Label ID="lblGender" runat="server" ForeColor="Red"></asp:Label>
                </td>
            </tr>
            <tr>
                <td class="auto-style2">
                    <h4>Education Qualification:</h4>
                </td>
                <td>
                    <asp:TextBox ID="txtEducation" runat="server"></asp:TextBox>
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="rfvEducation" runat="server" ControlToValidate="txtEducation" ErrorMessage="*" ForeColor="Red" ValidationGroup="Submit"></asp:RequiredFieldValidator>
                </td>
                <td>&nbsp;</td>
                <td>
                    <asp:RegularExpressionValidator ID="reEducation" runat="server" ControlToValidate="txtEducation" ErrorMessage="Enter Only Characters" ForeColor="Red" ValidationExpression="^[A-Za-z]+$"></asp:RegularExpressionValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style2">
                    <h4>Address 1:</h4>
                </td>
                <td>
                    <asp:TextBox ID="txtAddress1" runat="server"></asp:TextBox>
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="rfvAddress1" runat="server" ControlToValidate="txtAddress1" ErrorMessage="*" ForeColor="Red" ValidationGroup="Submit"></asp:RequiredFieldValidator>
                </td>
                <td></td>
                <td>
                    <asp:RegularExpressionValidator ID="reAddress1" runat="server" ControlToValidate="txtAddress1" ErrorMessage="Invalid chars in the Address1" ForeColor="Red" ValidationExpression="^[-A-Z a-z0-9,:/.]+$"></asp:RegularExpressionValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style2">
                    <h4>Address 2:</h4>
                </td>
                <td>
                    <asp:TextBox ID="txtAddress2" runat="server"></asp:TextBox>
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="rfvAddress2" runat="server" ControlToValidate="txtAddress2" ErrorMessage="*" ForeColor="Red" ValidationGroup="Submit"></asp:RequiredFieldValidator>
                </td>
                <td>&nbsp;</td>
                <td>
                    <asp:RegularExpressionValidator ID="reAddress2" runat="server" ControlToValidate="txtAddress2" ErrorMessage="Invalid chars in the Address2" ForeColor="Red" ValidationExpression="^[-A-Z a-z0-9,:/.]+$"></asp:RegularExpressionValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style2">
                    <h4>State:</h4>
                </td>
                <td>
                    <asp:TextBox ID="txtState" runat="server"></asp:TextBox>
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="rfvState" runat="server" ControlToValidate="txtState" ErrorMessage="*" ForeColor="Red" ValidationGroup="Submit"></asp:RequiredFieldValidator>
                </td>
                <td>&nbsp;</td>
                <td>
                    <asp:RegularExpressionValidator ID="reState" runat="server" ControlToValidate="txtState" ErrorMessage="Enter Only Characters" ForeColor="Red" ValidationExpression="^[A-Z a-z]+$"></asp:RegularExpressionValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style2">
                    <h4>Country:</h4>
                </td>
                <td>
                    <asp:TextBox ID="txtCountry" runat="server"></asp:TextBox>
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="rfvCountry" runat="server" ControlToValidate="txtCountry" ErrorMessage="*" ForeColor="Red" ValidationGroup="Submit"></asp:RequiredFieldValidator>
                </td>
                <td>&nbsp;</td>
                <td>
                    <asp:RegularExpressionValidator ID="reCountry" runat="server" ControlToValidate="txtCountry" ErrorMessage="Enter Only Characters" ForeColor="Red" ValidationExpression="^[A-Z a-z]+$"></asp:RegularExpressionValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style2">
                    <h4>Courses Applied:</h4>
                </td>
                <td>
                    <asp:CheckBox ID="cbMPC" runat="server" Text="MPC" />
                    <asp:CheckBox ID="cbBIPIC" runat="server" Text="BIPC" />
                </td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
                <td>
                    <asp:Label ID="lblCourse" runat="server" ForeColor="Red"></asp:Label>
                </td>
            </tr>
            <tr>
                <td class="auto-style2">
                    <h4>Duration:</h4>
                </td>
                <td>
                    <asp:DropDownList ID="ddlIsFulltime" runat="server">
                        <asp:ListItem>-SELECT-</asp:ListItem>
                        <asp:ListItem Text="FULL TIME" Value="FULL TIME"></asp:ListItem>
                        <asp:ListItem Text="PART TIME" Value="PART TIME"></asp:ListItem>
                    </asp:DropDownList>
                </td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
                <td>
                    <asp:Label ID="lblDuration" runat="server" ForeColor="Red"></asp:Label>
                </td>
            </tr>
            <tr>
                <td class="auto-style2">
                    <h4>Fee:</h4>
                </td>
                <td>
                    <asp:TextBox ID="txtFee" runat="server" MaxLength="6"></asp:TextBox>
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="rfvFee" runat="server" ControlToValidate="txtFee" ErrorMessage="*" ForeColor="Red" ValidationGroup="Submit"></asp:RequiredFieldValidator>
                </td>
                <td>&nbsp;</td>
                <td>
                    <asp:RegularExpressionValidator ID="reFee" runat="server" ControlToValidate="txtFee" ErrorMessage="Enter Only Numbers" ForeColor="Red" ValidationExpression="^[0-9]+$"></asp:RegularExpressionValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style3" colspan="5">
                    <asp:Label ID="lblmsg" runat="server"></asp:Label>
                </td>
            </tr>
            <tr>
                <td colspan="5" style="text-align: center;">
                    <asp:Button ID="btnSubmit" Text="Submit" runat="server" OnClick="btnSubmit_Click1" ValidationGroup="Submit"  />
                </td>
            </tr>
            <tr>
                <td colspan="5" style="text-align: center;">
                    &nbsp;</td>
            </tr>
            <tr>
                <td colspan="5" style="text-align: center;">
                    <asp:Button ID="btnupdate" runat="server" OnClick="btnupdate_Click" Text="Update" />
                </td>
            </tr>
        </table>
    </div>
</asp:Content>
