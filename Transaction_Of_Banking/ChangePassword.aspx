<%@ Page Title="" Language="C#" MasterPageFile="~/TopHeader.Master" AutoEventWireup="true" CodeBehind="ChangePassword.aspx.cs" Inherits="Transaction_Of_Banking.ChangePassword" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
	<table align="center">
		<tr>
			<td colspan="2" align="center">
				<h3>Change Password</h3>
			</td>
		</tr>
		<tr>
			<td >
				<asp:Label ID="Label2" runat="server" Text="New Password"></asp:Label>
				
			</td>
			<td>
				<asp:TextBox ID="txtNewPassword" runat="server" Height="28px" Width="200px" TextMode="Password"></asp:TextBox>
				
				<asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="*" ForeColor="Red"
					ControlToValidate="txtNewPassword" SetFocusOnError="true" Display="Dynamic"></asp:RequiredFieldValidator>
				</td>
		</tr>
		<tr>
			<td >
				<asp:Label ID="Label1" runat="server" Text="Confirm Password"></asp:Label>
				
			</td>
			<td>
				<asp:TextBox ID="txtConfirmPassword" runat="server" Height="28px" Width="200px" TextMode="Password"></asp:TextBox>
				
				<asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="*" ForeColor="Red"
					ControlToValidate="txtConfirmPassword" SetFocusOnError="true" Display="Dynamic" ControlToCompare="txtNewPassword"></asp:RequiredFieldValidator>
				</td>
		</tr>
		 <tr>
		     <td>
			<asp:Button ID="btfChangePassword" runat="server" Text="Change Password" Height="28px" onclick="btfChangePassword_Click" Width="142px"/>
		     </td>
		<td align="center">
				<asp:Button ID="btfCancelPassword" runat="server" Text="Cancel" Height="28px" onclick="btfCancelPassword_Click"  Width="106px"/>
				 </td>
		
			<td colspan="2">
				<div id="error" runat="server" style="color:red">
                    </div>
			</td>
		
		</tr>
		    </table>

</asp:Content>
