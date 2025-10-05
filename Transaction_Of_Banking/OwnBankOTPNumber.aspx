<%@ Page Title="" Language="C#" MasterPageFile="~/TopHeader.Master" AutoEventWireup="true" CodeBehind="OwnBankOTPNumber.aspx.cs" Inherits="Transaction_Of_Banking.OwnBankOTPNumber" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
	<table  align="center" class="auto-style1">
		<tr>
			<td colspan="2" align="center">
				<h3> Own Bank OTP Number</h3>
			</td>
		</tr>
		<tr>
			 <td >
				<asp:Label ID="Label2" runat="server" Text="OTP"></asp:Label>
			</td>
			<td>
				<asp:TextBox ID="TxtOTP" runat="server" Height="28px" Width="200px"></asp:TextBox>
				<asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ErrorMessage="*" ForeColor="Red"
					ControlToValidate="TxtOTP" SetFocusOnError="true" Display="Dynamic"></asp:RequiredFieldValidator>
				
              </td>
			</tr>
		<tr>
		     <td>
			<asp:Button ID="btfConfirmPassword" runat="server" Text="Confirm " Height="28px" onclick="btfConfirmPassword_Click" Width="142px"/>
		     </td>
		<td align="center">
				<asp:Button ID="htfCancelPassword" runat="server" Text="Cancel" Height="28px" onclick="htfCancelPassword_Click"  Width="106px"/>
				 </td>
		
			<td colspan="2">
				<div id="error" runat="server" style="color:red">
                    </div>
			</td>
		
		</tr>
		</table>
</asp:Content>
