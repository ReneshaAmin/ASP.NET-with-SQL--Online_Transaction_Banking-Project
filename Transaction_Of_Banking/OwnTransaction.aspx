<%@ Page Title="" Language="C#" MasterPageFile="~/TopHeader.Master" AutoEventWireup="true" CodeBehind="OwnTransaction.aspx.cs" Inherits="Transaction_Of_Banking.OwnTransaction" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
	<style type="text/css">
		.auto-style1 {
			width: 269px;
		}
		.auto-style2 {
			height: 37px;
		}
		.auto-style3 {
			width: 50%;
			height: 81px;
		}
		.auto-style4 {
			width: 269px;
			height: 81px;
		}
		.auto-style5 {
			height: 29px;
		}
	</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
	<table align="center">
		<tr>
			<td colspan="2" align="center" class="auto-style5">
				<h3>Own Bank Transaction</h3>
			</td>
		</tr>
		<tr>
			<td style="width:50%"">
				<asp:Label ID="Label1" runat="server" Text="User Account"></asp:Label>
			</td>
			<td class="auto-style1">
				<asp:DropDownList ID="ddlUserAccount" runat="server" Height="35px" Width="205px" >
					<asp:ListItem Value="0">Please Select your AccountNumber</asp:ListItem>
				</asp:DropDownList>
				
			</td>
		</tr>
		<tr>
			<td style="width:50%">
				<asp:Label ID="Label2" runat="server" Text="Beneficiary Account"></asp:Label>
			</td>
			<td class="auto-style1">
				<asp:DropDownList ID="ddlBeneficiaryAccount" runat="server" Height="34px" Width="200px" DataSourceID="SqlDataSource3" DataTextField="AccountName" 
					DataValueField="AccountNo"></asp:DropDownList>
				<asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:TransactionBankingConnectionString %>" SelectCommand="SELECT * FROM [BeneficiaryManagement]"></asp:SqlDataSource>
				
			</td>
	
			
		</tr>
		<tr>
			<td class="auto-style3">
				<asp:Label ID="Label3" runat="server" Text="Remarks"></asp:Label>
			</td>
		     <td class="auto-style4">
				<asp:TextBox ID="TxtRemarks" runat="server" Height="30px" Width="191px" ></asp:TextBox>
				<asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="*" ForeColor="Red"
					ControlToValidate="TxtRemarks" SetFocusOnError="true" Display="Dynamic"></asp:RequiredFieldValidator>
				
              </td>
		</tr>
		
		
		<tr>
			<td style="width:50%">
				<asp:Label ID="Label5" runat="server" Text="Amount"></asp:Label>
			</td>
			<td class="auto-style1">
				<asp:TextBox ID="TxtAmount" runat="server" Height="30px" Width="190px"></asp:TextBox>
				<asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="*" ForeColor="Red"
					ControlToValidate="TxtAmount" SetFocusOnError="true" Display="Dynamic"></asp:RequiredFieldValidator>
			</td>
		</tr>
		<tr>
		     <td align="center">
				 <asp:Button ID="btnRegister" runat="server" Text="Send" Height="28px" onclick="btnRegister_Click" Width="111px"/>
		     </td> 
		    <td class="auto-style1">
				<asp:Button ID="btnCancel" runat="server" Text="Cancel" Height="28px" onclick="btnCancel_Click"  Width="104px"/>
		    </td> 
		</tr>
		<tr>
			<td colspan="2" class="auto-style2">
				<div id="error" runat="server" style="color:red">
                    </div>
			</td>
		
		</tr>
</table>
</asp:Content>
