<%@ Page Title="" Language="C#" MasterPageFile="~/TopHeader.Master" AutoEventWireup="true" CodeBehind="ForgotPassword.aspx.cs" Inherits="Transaction_Of_Banking.ForgotPassword" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
	<style type="text/css">
		.auto-style1 {
			width: 50%;
		}
		.auto-style2 {
			margin-left: 0px;
		}
	</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
	<table align="center" class="auto-style3">
			<tr>
			<td colspan="2" align="center">
				<h3>Forgot Password</h3>
			</td>
		</tr>
		<tr>
			<td >
				<asp:Label ID="Label4" runat="server" Text="User Name"></asp:Label>
			</td>
			<td>
                 <asp:Label ID="lblUsername" runat="server"></asp:Label>
              </td>
		</tr>
		<tr>
			<td >
				<asp:Label ID="Label1" runat="server" Text="Security Question"></asp:Label>
			</td>
			<td>
				<asp:Label ID="lblSecurityQuestion" runat="server" Height="28px" Width="200px" CssClass="auto-style2"></asp:Label>
		</tr>
		<tr>
			<td >
				<asp:Label ID="Label2" runat="server" Text="Answer"></asp:Label>
				<asp:HiddenField ID="hdnAnswer" runat="server" />
			</td>
			<td>
				<asp:TextBox ID="txtAnswer" runat="server" Height="28px" Width="200px"></asp:TextBox>
				
				<asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="*" ForeColor="Red"
					ControlToValidate="txtAnswer" SetFocusOnError="true" Display="Dynamic"></asp:RequiredFieldValidator>
				</td>
		</tr>
		 <tr>
		     <td>
			<asp:Button ID="ccforgot_Password" runat="server" Text="Submit" Height="28px" onclick="ccforgot_Password_Click" Width="90px"/>
		     </td>
		<td>
				<asp:Button ID="ccCancel_Password" runat="server" Text="Cancel" Height="28px" onclick="ccCancel_Password_Click"  Width="90px"/>
				 </td>
		
			<td colspan="2">
				<div id="error" runat="server" style="color:red">
                    </div>
			</td>
		
		</tr>
		    </table>
</asp:Content>
