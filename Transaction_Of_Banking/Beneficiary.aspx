<%@ Page Title="" Language="C#" MasterPageFile="~/TopHeader.Master" AutoEventWireup="true" CodeBehind="Beneficiary.aspx.cs" Inherits="Transaction_Of_Banking.Beneficiary" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
	<table align="center">
		<tr>
			<td colspan="2" align="center">
				<h3>Beneficiary Management</h3>
			</td>
		</tr>
		<tr>
			<td style="width:50%"">
				<asp:Label ID="Label1" runat="server" Text="Account No"></asp:Label>
			</td>
			<td>
				<asp:TextBox ID="txtAccountNo" runat="server" Height="28px" Width="200px"></asp:TextBox>
				<asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="*" ForeColor="Red"
					ControlToValidate="txtAccountNo" SetFocusOnError="true" Display="Dynamic"></asp:RequiredFieldValidator>
			</td>
		</tr>
		<tr>
			<td style="width:50%">
				<asp:Label ID="Label2" runat="server" Text="Account Name"></asp:Label>
			</td>
			<td>
				<asp:TextBox ID="TxtAccountName" runat="server" Height="28px" Width="200px"></asp:TextBox>
				<asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ErrorMessage="*" ForeColor="Red"
					ControlToValidate="TxtAccountName" SetFocusOnError="true" Display="Dynamic"></asp:RequiredFieldValidator>
			</td>	
	
			
		</tr>
		<tr>
			<td style="width:50%">
				<asp:Label ID="Label3" runat="server" Text="Short Name"></asp:Label>
			</td>
		     <td>
				<asp:TextBox ID="TxtShortName" runat="server" Height="28px" Width="200px"></asp:TextBox>
				<asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="*" ForeColor="Red"
					ControlToValidate="TxtShortName" SetFocusOnError="true" Display="Dynamic"></asp:RequiredFieldValidator>
				
              </td>
		</tr>
		<tr>
			<td>
				<asp:Label ID="Label4" runat="server" Text="Transaction Type"></asp:Label>
			</td>
			<td>
				
                <asp:CheckBoxList runat="server" ID="checkTransactionType">
					<asp:ListItem >Own Bank Type</asp:ListItem>
					<asp:ListItem >Other Bank Type through</asp:ListItem>
					<asp:ListItem >Other Bank Type EFT</asp:ListItem>
					<asp:ListItem >Other Bank Type RTGS</asp:ListItem>
					<asp:ListItem >Other Bank Type NPS</asp:ListItem>
                </asp:CheckBoxList>
				
			</td>
		</tr>
		
		<tr>
			<td style="width:50%">
				<asp:Label ID="Label5" runat="server" Text="Bank Name"></asp:Label>
			</td>
			<td>
				<asp:TextBox ID="TxtBankName" runat="server" Height="28px" Width="200px" ></asp:TextBox>
				<asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="*" ForeColor="Red"
					ControlToValidate="TxtBankName" SetFocusOnError="true" Display="Dynamic"></asp:RequiredFieldValidator>
			</td>
		</tr>
		<tr>
			<td style="width:50%">
				<asp:Label ID="Label11" runat="server" Text="Branch"></asp:Label>
			</td>
			<td>
				<asp:TextBox ID="TxtBranch" runat="server" Height="28px" Width="200px"></asp:TextBox>
				<asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ErrorMessage="*" ForeColor="Red"
					ControlToValidate="TxtBranch" SetFocusOnError="true" Display="Dynamic"></asp:RequiredFieldValidator>
				</td>
		</tr><tr>
		     <td align="center">
				 <asp:Button ID="btnRegister" runat="server" Text="Save" Height="28px" onclick="btnRegister_Click" Width="95px"/>
		     </td> 
		    <td>
				<asp:Button ID="btnCancel" runat="server" Text="Cancel" Height="28px" onclick="btnCancel_Click"  Width="90px"/>
		    </td> 
		</tr>
		<tr>
			<td colspan="2">
				<div id="error" runat="server" style="color:red">
                    </div>
			</td>
		
		</tr>
</table>
</asp:Content>
