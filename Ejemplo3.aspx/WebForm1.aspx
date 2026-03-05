<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="Ejemplo3.aspx.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>

            <asp:Label runat="server" Font-Bold="true" Text="Cliente" /><br />
            <asp:Table runat="server">
                <asp:TableRow>
                    <asp:TableCell>
                        <asp:Label runat="server"  Text="Código postal"/>
                    </asp:TableCell><asp:TableCell>
                        <asp:TextBox runat="server" ID="txtZipCode" />
                        <asp:RegularExpressionValidator runat="server" 
                            ControlToValidate="txtZipCode" Display="Dynamic" 
                            ForeColor="Red" SetFocusOnError="true" 
                            Text="*Zip code is invalid. 
                            Please enter a zip code of the from: ####." 
                            ValidationExpression="\d{5}" />
                    </asp:TableCell></asp:TableRow><asp:TableRow>
                 <asp:TableCell>
                     <asp:Label runat="server"  Text="Teléfono"/>
                 </asp:TableCell><asp:TableCell>
                     <asp:TextBox runat="server" ID="txtPhone" />
                     <asp:RegularExpressionValidator runat="server" 
                         ControlToValidate="txtPhone" Display="Dynamic" 
                         ForeColor="Red" SetFocusOnError="true" 
                         Text="*Phone number is invalid.  Please enter a
                         phone number of the form: ###-###-###." 
                         ValidationExpression="\d{3}\-\d{3}\-\d{4}" />
                 </asp:TableCell></asp:TableRow><asp:TableRow>
                <asp:TableCell>
                    <asp:Label runat="server"  Text="Dirección de correo"/>
                </asp:TableCell><asp:TableCell>
                    <asp:TextBox runat="server" ID="txtEmailAddress" />
                    <asp:RegularExpressionValidator runat="server" 
                        ControlToValidate="txtEmailAddress" Display="Dynamic" 
                        ForeColor="Red" SetFocusOnError="true" 
                        Text="*Email address is invalid. 
                        Please enter an email address of the form: xxx@yyy.zzz." 
                        ValidationExpression="\S+\@\S+\.\S+" />
                </asp:TableCell></asp:TableRow><asp:TableRow>
            <asp:TableCell>
                <asp:Label runat="server"  Text="Contraseña"/>
            </asp:TableCell><asp:TableCell>
                <asp:TextBox runat="server" ID="txtPassword" />
                <asp:RegularExpressionValidator runat="server" 
                    ControlToValidate="txtPassword" Display="Dynamic" 
                    ForeColor="Red" SetFocusOnError="true" 
                    Text="*Contraseña no válida. Ingrese una 
                    contraseña de entre 5 y 10 caracteres." 
                    ValidationExpression="\S{5,10}" />
            </asp:TableCell></asp:TableRow></asp:Table><asp:Button runat="server" ID="btnSave" Text="Save" OnClick="btnSave_Click" /></div>
    </form>
</body>
</html>
