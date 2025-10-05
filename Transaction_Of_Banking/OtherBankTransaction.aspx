<%@ Page Title="" Language="C#" MasterPageFile="~/TopHeader.Master" AutoEventWireup="true" CodeBehind="OtherBankTransaction.aspx.cs" Inherits="Transaction_Of_Banking.OtherBankTransaction" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
	<style type="text/css">
		.auto-style1 {
			margin-left: 0px;
		}
		.auto-style2 {
			width: 50%;
			height: 43px;
		}
		.auto-style3 {
			height: 43px;
			margin-left: 0px;
		}
	</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
	<table align="center">
		<tr>
			<td colspan="2" align="center">
				<h3>Other Bank Transaction</h3>
			</td>
		</tr>
		<tr>
			<td style="width:50%"">
				<asp:Label ID="Label4" runat="server" Text="Channel"></asp:Label>
			</td>
			<td>
				<asp:RadioButtonList ID="RadioChannel" runat="server" CssClass="auto-style1" Width="145px">
					<asp:ListItem>RTGS</asp:ListItem><asp:ListItem>EFT</asp:ListItem>
					<asp:ListItem>NPSB</asp:ListItem>
				</asp:RadioButtonList>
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
				<asp:DropDownList ID="ddlBeneficiaryAccount" runat="server" Height="35px" Width="205px" DataSourceID="SqlDataSource3" DataTextField="AccountName" 
					DataValueField="AccountNo">

				</asp:DropDownList>
				<asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:TransactionBankingConnectionString %>" SelectCommand="SELECT * FROM [BeneficiaryManagement]"></asp:SqlDataSource>
				
			</td>
	
			
		</tr>
		<tr>
			<td style="width:50%">
				<asp:Label ID="Label3" runat="server" Text="BankName"></asp:Label>
			</td>
		     <td>
				<asp:TextBox ID="txtBankName" runat="server" Height="28px" Width="200px"></asp:TextBox>
				<asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="*" ForeColor="Red"
					ControlToValidate="txtBankName" SetFocusOnError="true" Display="Dynamic"></asp:RequiredFieldValidator>
				
              </td>
		</tr>
		
		
		<tr>
			<td style="width:50%">
				<asp:Label ID="Label5" runat="server" Text="Branch"></asp:Label>
			</td>
			<td >
				<asp:TextBox ID="TxtBranch" runat="server" Height="28px" Width="200px" ></asp:TextBox>
				<asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="*" ForeColor="Red"
					ControlToValidate="TxtBranch" SetFocusOnError="true" Display="Dynamic"></asp:RequiredFieldValidator>
			</td>
		</tr>
		
		
			<tr>
			<td style="width:50%">
				<asp:Label ID="Label6" runat="server" Text="Routing No"></asp:Label>
			</td>
			<td class="auto-style1">
				<asp:TextBox ID="TxtRoutingNo" runat="server" Height="28px" Width="200px" ></asp:TextBox>
				<asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="*" ForeColor="Red"
					ControlToValidate="TxtRoutingNo" SetFocusOnError="true" Display="Dynamic"></asp:RequiredFieldValidator>
			</td>
		</tr>

		<tr>
			<td style="width:50%">
				<asp:Label ID="Label7" runat="server" Text="Amount"></asp:Label>
			</td>
			<td class="auto-style1">
				<asp:TextBox ID="TxtAmount" runat="server" Height="28px" Width="200px" ></asp:TextBox>
				<asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="*" ForeColor="Red"
					ControlToValidate="TxtAmount" SetFocusOnError="true" Display="Dynamic"></asp:RequiredFieldValidator>
			</td>
		</tr>
		<tr>
			<td class="auto-style2">
				<asp:Label ID="Label8" runat="server" Text="Remarks"></asp:Label>
			</td>
			<td class="auto-style3">
				<asp:TextBox ID="txtRemarks" runat="server" Height="28px" Width="200px" ></asp:TextBox>
				<asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ErrorMessage="*" ForeColor="Red"
					ControlToValidate="txtRemarks" SetFocusOnError="true" Display="Dynamic"></asp:RequiredFieldValidator>
			</td>
		</tr>
		<tr>
		     <td >
				 <asp:Button ID="Bttseand" runat="server" Text="Save" Height="34px" OnClick="Bttseand_Click" Width="125px"/>
				 </td>
				
		    <td class="auto-style1">
				<asp:Button ID="ButCancel" runat="server" Text="Cancel" OnClick="ButCancel_Click" Width="125px"  Height="34px"/>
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
