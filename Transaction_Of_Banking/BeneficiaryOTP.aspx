<%@ Page Title="" Language="C#" MasterPageFile="~/TopHeader.Master" AutoEventWireup="true" CodeBehind="BeneficiaryOTP.aspx.cs" Inherits="Transaction_Of_Banking.BeneficiaryOTP" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
	<style type="text/css">
		.auto-style2 {
			width: 288px;
		}
		.auto-style3 {
			width: 121px;
		}
	</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
	<table align="center" class="auto-style2" >
			<tr>
			<td colspan="2" align="center">
				<h3>Benificiary Validated With OTP</h3>
			</td>
		</tr>
	<tr>
		<td  colspan="2" >
				<asp:Label ID="Label2" runat="server" Text="Email"></asp:Label>
				
			
			
				<asp:TextBox ID="tbEmail" runat="server" Height="25px" Width="169px" style="margin-left: 10px" ForeColor="Silver"></asp:TextBox>
				<asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="*" ForeColor="Red"
					ControlToValidate="tbEmail" SetFocusOnError="true" Display="Dynamic"></asp:RequiredFieldValidator>
				
			</td>
    </tr>
			
			
		<tr>
			<td class="auto-style3">
				 <asp:Button ID="OTPLogin" runat="server" Text="Validate"  onclick="OTPLogin_Click1" Width="120px" Height="35px"/>
		     </td> 
				<td>
				 <asp:Button ID="OTPCancel" runat="server" Text="Cancel"  onclick="OTPCancel_Click" Width="104px" Height="35px"/>
		     </td> 
				<td colspan="2">
				<div id="error" runat="server" style="color:red">
                    </div>
			</td>
			</tr>
	</table>
</asp:Content>
