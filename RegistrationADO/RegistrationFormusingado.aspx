<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RegistrationFormusingado.aspx.cs" Inherits="RegistrationADO.RegistrationFormusingado" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table align="center">
                <tr>
                    <td>
                        <h1>RegistrationForm</h1>
                    </td>
                </tr>
                <tr>
                    <td>
                        Firstname:<asp:TextBox ID="txtfname" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvfname" runat="server" ControlToValidate="txtfname"
                            ErrorMessage="please enter firstname" ForeColor="Red"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revfname" runat="server" ControlToValidate="txtfname"
                            ValidationExpression="^[a-zA-Z]+$" ErrorMessage="please enter alphabets only" ForeColor="Red">

                        </asp:RegularExpressionValidator>
                    </td>
                </tr>
                <tr>
                    <td>

                         Lastname:<asp:TextBox ID="txtlname" runat="server"></asp:TextBox>
 <asp:RequiredFieldValidator ID="rfvlname" runat="server" ControlToValidate="txtlname"
     ErrorMessage="please enter lastname" ForeColor="Red"></asp:RequiredFieldValidator>
 <asp:RegularExpressionValidator ID="revlname" runat="server" ControlToValidate="txtlname"
     ValidationExpression="^[a-zA-Z]+$" ErrorMessage="please enter alphabets only" ForeColor="Red">

 </asp:RegularExpressionValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        Mobilenumber<asp:TextBox ID="txtmbl" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvmbl" runat="server" ControlToValidate="txtmbl"
                            ErrorMessage="please enter ur mobile num" ForeColor="Red"
></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revmbl" runat="server" ControlToValidate="txtmbl"
                            ValidationExpression="^\d{10}$"
                            ErrorMessage="please enter 10 digits only" ForeColor="Red"></asp:RegularExpressionValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        email<asp:TextBox ID="txtemail" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvemail" runat="server" ControlToValidate="txtemail"
                            ErrorMessage="please enter email" ForeColor="Red"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revemail" runat="server" ControlToValidate="txtemail"
                            ValidationExpression="^\w+([.-]?\w+)*@\w+([.-]?\w+)*(\.\w{2,3})+$" ErrorMessage ="please enter valid email"
                            ForeColor="Red"></asp:RegularExpressionValidator>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Button ID="btnSubmit" runat="server" Text="Register" OnClick="btnSubmit_Click" />
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
