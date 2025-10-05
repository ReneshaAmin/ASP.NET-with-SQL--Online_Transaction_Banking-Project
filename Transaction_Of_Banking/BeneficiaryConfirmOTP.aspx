<%@ Page Title="" Language="C#" MasterPageFile="~/TopHeader.Master" AutoEventWireup="true" CodeBehind="BeneficiaryConfirmOTP.aspx.cs" Inherits="Transaction_Of_Banking.BeneficiaryConfirmOTP" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
	<style type="text/css">
		.auto-style1 {
			width: 331px;
			height: 124px;
		}
	</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
	<table  align="center" class="auto-style1">
		<tr>
			<td colspan="2" align="center">
				<h3>Benificiary Confirm OTP</h3>
			</td>
		</tr>
		<tr>
		<td  colspan="2" >
				<asp:Label ID="Label2" runat="server" Text="Confirm OTP"></asp:Label>
				
			
			
				<asp:TextBox ID="txtConfirmOTP" runat="server" Height="33px" Width="169px" style="margin-left: 10px" ></asp:TextBox>
				<asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="*" ForeColor="Red"
					ControlToValidate="txtConfirmOTP" SetFocusOnError="true" Display="Dynamic"></asp:RequiredFieldValidator>
				
			</td>
    </tr>
		<tr>
		
		     <td>
			<asp:Button ID="btfConfirmPassword" runat="server" Text="Confirm" Height="28px" onclick="btfConfirmPassword_Click" Width="142px"/>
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
