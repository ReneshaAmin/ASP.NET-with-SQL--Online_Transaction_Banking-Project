<%@ Page Title="" Language="C#" MasterPageFile="~/TopHeader.Master" AutoEventWireup="true" CodeBehind="OTP.aspx.cs" Inherits="Transaction_Of_Banking.OTP" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
	<style type="text/css">
		.auto-style1 {
			margin-left: 0px;
		}
		</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
	<table align="center" >
			<tr>
			<td colspan="2" align="center">
				<h3>Validated With OTP</h3>
			</td>
		</tr>
	<tr>
		<td  colspan="2" >
				<asp:Label ID="Label2" runat="server" Text="Email"></asp:Label>
				
		
				<asp:TextBox ID="txtEmail" runat="server" Height="28px" Width="200px" CssClass="auto-style1" ForeColor="Silver"></asp:TextBox>
				<asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="*" ForeColor="Red"
					ControlToValidate="txtEmail" SetFocusOnError="true" Display="Dynamic"></asp:RequiredFieldValidator>
				
				
				</td>
    </tr>
			
			
		<tr>
			<td>
				 <asp:Button ID="otpLogin" runat="server" Text="Validate"  onclick="otpLogin_Click" Width="131px" Height="35px"/>
		     </td> 
				<td>
				 <asp:Button ID="BfbCancel" runat="server" Text="Cancel"  onclick="BfbCancel_Click" Width="112px" Height="35px" CssClass="auto-style1"/>
		     </td> 
				<td colspan="2">
				<div id="error" runat="server" style="color:red">
                    </div>
			</td>
			</tr>
	</table>
</asp:Content>
