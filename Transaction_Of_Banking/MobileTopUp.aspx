<%@ Page Title="" Language="C#" MasterPageFile="~/TopHeader.Master" AutoEventWireup="true" CodeBehind="MobileTopUp.aspx.cs" Inherits="Transaction_Of_Banking.MobileTopUp" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
	<style type="text/css">
		.auto-style1 {
			width: 200px;
		}
		.auto-style2 {
			width: 199px;
		}
		.auto-style3 {
			width: 167px;
		}
	</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
	<table align="center">
		<tr>
			<td colspan="2" align="center">
				<h3>Mobile Top Up</h3>
			</td>
		</tr>
		<tr>
			<td style="width:50%"">
				<asp:Label ID="Label1" runat="server" Text="User Account"></asp:Label>
			</td>
			<td class="auto-style3">
				<asp:DropDownList ID="ddlUserAccount" runat="server" Height="35px" Width="205px" DataSourceID="SqlDataSource2" DataTextField="UserAccountNo"
					DataValueField="UseAccountId">
				</asp:DropDownList>
				<asp:SqlDataSource ID="SqlDataSource2" runat="server"
				ConnectionString="<%$ ConnectionStrings:TransactionBankingConnectionString %>" SelectCommand="SELECT * FROM [UserAccount]"></asp:SqlDataSource>
				
			</td>
		</tr>
		<tr>
			<td style="width:50%"">
				<asp:Label ID="Label4" runat="server" Text="Operator"></asp:Label>
			</td>
			<td>
				<asp:RadioButtonList ID="RadioOperator" runat="server" CssClass="auto-style1" Width="145px">
					<asp:ListItem>GP</asp:ListItem>
					<asp:ListItem>Robi</asp:ListItem>
					<asp:ListItem>BL</asp:ListItem>
				</asp:RadioButtonList>
			</td>
		</tr>
		<tr>
			<td>
				<asp:Label ID="Label2" runat="server" Text="Mobile No"></asp:Label>
			</td>
			<td >
				<asp:TextBox ID="TxtMobileNo" runat="server" Height="28px" Width="198px"></asp:TextBox>
				<asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="*" ForeColor="Red"
					ControlToValidate="TxtMobileNo" SetFocusOnError="true" Display="Dynamic"></asp:RequiredFieldValidator>
			</td>
		</tr>
		<tr>
			<td style="width:50%"">
				<asp:Label ID="Label3" runat="server" Text="Paid"></asp:Label>
			</td>
			<td>
				<asp:RadioButtonList ID="RadioPaid" runat="server" CssClass="auto-style1" Width="145px">
					<asp:ListItem>Prepaid</asp:ListItem>
					<asp:ListItem>Postpaid</asp:ListItem>
					
				</asp:RadioButtonList>
			</td>
		</tr>
		
		<tr>
			<td style="width:50%">
				<asp:Label ID="Label7" runat="server" Text="Amount"></asp:Label>
			</td>
			<td class="auto-style3">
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
		     <td align="center">
				 <asp:Button ID="btnRegister" runat="server" Text="Recharge" Height="34px" onclick="btnRegister_Click" Width="125px"/>
		     </td> 
		    <td class="auto-style3">
				<asp:Button ID="btnCancel" runat="server" Text="Cancel" Height="33px" onclick="btnCancel_Click"  Width="113px"/>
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
