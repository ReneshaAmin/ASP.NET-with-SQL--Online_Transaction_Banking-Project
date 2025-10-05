<%@ Page Title="" Language="C#" MasterPageFile="~/TopHeader.Master" AutoEventWireup="true" CodeBehind="confirmWithOTP.aspx.cs" Inherits="Transaction_Of_Banking.confirmWithOTP" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
	<style type="text/css">
		.auto-style1 {
			width: 371px;
			height: 134px;
		}
	</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<table align="center" class="auto-style1">
		<tr>
			<td colspan="2" align="center">
				<h3>Confirm OTP</h3>
			</td>
		</tr>
		
		     <td>
			<asp:Button ID="btfConfirmPassword" runat="server" Text="Confirm Password" Height="28px" onclick="btfConfirmPassword_Click" Width="142px"/>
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
	</table>
</asp:Content>
