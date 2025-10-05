<%@ Page Title="" Language="C#" MasterPageFile="~/TopHeader.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Transaction_Of_Banking.Login" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
	<table align="center">
		<tr>
			<td colspan="4"align="center">
				<h3>Login</h3>
			</td>
		</tr>
		<tr>
			<td>
				<asp:Label ID="Label1" runat="server" Text="User Name"></asp:Label>
			</td>
		
			<td>
				<asp:TextBox ID="TxtUsername" runat="server" Height="28px" Width="200px"></asp:TextBox>
				<asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="*" ForeColor="Red"
					ControlToValidate="TxtUsername" SetFocusOnError="true" Display="Dynamic"></asp:RequiredFieldValidator>
			</td>
			<td style="padding-right:40px;">

			</td>
		
			
			<td></td>
		</tr>
		<tr>
			<td>
				<asp:Label ID="Label2" runat="server" Text="Password"></asp:Label>
			</td>
			<td>
				<asp:TextBox ID="TxtPassword" runat="server" Height="28px" Width="200px"></asp:TextBox>
				<asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="*" ForeColor="Red"
					ControlToValidate="TxtPassword" SetFocusOnError="true" Display="Dynamic"></asp:RequiredFieldValidator>
			</td>
			<td></td>
			<td></td>
			
		</tr>
		<tr>
			<td colspan="1" style="padding-left:20px;">
				<asp:Button ID="btnLogin" runat="server" Text="Login" Height="28px" OnClick="btnLogin_Click" Width="85px" />

			</td>
			<td style="padding-left:20px;">
				<asp:button ID="brtRegister" runat="server" text="Register" OnClick="brtRegister_Click"  />
			</td>
		</tr>
		<tr>
			<td colspan="1">
				<div id="error" runat="server" style="color:red">
                 </div>
			</td>
			<td>
				<asp:LinkButton ID="lbForgotPassword" runat="server" Height="28px" OnClick="lbForgotPassword_Click">Forgot Password</asp:LinkButton>
			</td>
			
		</tr>

	</table>
</asp:Content>
