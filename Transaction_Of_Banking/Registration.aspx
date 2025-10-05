<%@ Page Title="" Language="C#" MasterPageFile="~/TopHeader.Master" AutoEventWireup="true" CodeBehind="Registration.aspx.cs" Inherits="Transaction_Of_Banking.Registration" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
	</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
	<table align="center">
		<tr>
			<td colspan="2" align="center">
				<h3>Registration</h3>
			</td>
		</tr>
		<tr>
			<td style="width:50%"">
				<asp:Label ID="Label1" runat="server" Text="Account Number"></asp:Label>
			</td>
			<td><asp:Label ID="lbAccountNumber" runat="server"></asp:Label></td>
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
				<asp:Label ID="Label3" runat="server" Text="Account Type"></asp:Label>
			</td>
			<td><asp:Label ID="lbAccountType" runat="server" Text="Saving"></asp:Label></td>
		</tr>
		<tr>
			<td style="width:50%">
				<asp:Label ID="Label4" runat="server" Text="User Name"></asp:Label>
			</td>
			<td>
				<asp:TextBox ID="TxtUsername" runat="server" Height="28px" Width="200px"></asp:TextBox>
				<asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="*" ForeColor="Red"
					ControlToValidate="TxtUsername" SetFocusOnError="true" Display="Dynamic"></asp:RequiredFieldValidator>
				
              </td>
		</tr>
		
		<tr>
			<td style="width:50%">
				<asp:Label ID="Label5" runat="server" Text="Address"></asp:Label>
			</td>
			<td>
				<asp:TextBox ID="TxtAddress" runat="server" Height="28px" Width="200px" TextMode="Multiline"></asp:TextBox>
				<asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="*" ForeColor="Red"
					ControlToValidate="TxtAddress" SetFocusOnError="true" Display="Dynamic"></asp:RequiredFieldValidator>
			</td>
		</tr>
		<tr>
			<td style="width:50%">
				<asp:Label ID="Label11" runat="server" Text="Password"></asp:Label>
			</td>
			<td>
				<asp:TextBox ID="TxtPassword" runat="server" Height="28px" Width="200px"></asp:TextBox>
				<asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ErrorMessage="*" ForeColor="Red"
					ControlToValidate="TxtPassword" SetFocusOnError="true" Display="Dynamic"></asp:RequiredFieldValidator>
				</td>
		</tr>
		<tr>
			<td style="width:50%">
				<asp:Label ID="Label6" runat="server" Text="Gender" ></asp:Label>
			</td>
			<td>
				<asp:DropDownList ID="ddlGender" runat="server" Height="28px" Width="207px">
					<asp:ListItem>Male</asp:ListItem>
					<asp:ListItem>Female</asp:ListItem>
				</asp:DropDownList>
			</td>
		</tr>
		<tr>
			<td style="width:50%">
				<asp:Label ID="Label7" runat="server" Text="Mobile" ></asp:Label>
			</td>
			<td>
				<asp:TextBox ID="TxtMobile" runat="server" Height="28px" Width="200px"></asp:TextBox>
				<asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="*" ForeColor="Red"
					ControlToValidate="TxtMobile" SetFocusOnError="true" Display="Dynamic"></asp:RequiredFieldValidator>
			</td>
		</tr>
		<tr>
			<td style="width:50%">
				<asp:Label ID="Label8" runat="server" Text="Security Question" ></asp:Label>
			</td>
			<td>
				<asp:DropDownList ID="ddlSecurityQuestion" runat="server" Height="28px" Width="207px" DataSourceID="SqlDataSource1" DataTextField="SecurityQuestionName" DataValueField="SecurityQuestionId">
				</asp:DropDownList>
				<asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:TransactionBanking %>" 
					SelectCommand="SELECT * FROM [SecurityQuestion]"></asp:SqlDataSource>
			</td>
		</tr>
		<tr>
			<td style="width:50%">
				<asp:Label ID="Label9" runat="server" Text="Answer"></asp:Label>
			</td>
			<td>
				<asp:TextBox ID="TxtAnswer" runat="server" Height="28px" Width="200px"></asp:TextBox>
				<asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="*" ForeColor="Red"
					ControlToValidate="TxtAnswer" SetFocusOnError="true" Display="Dynamic"></asp:RequiredFieldValidator>
			</td>
		</tr>
		<tr>
			<td style="width:50%">
				<asp:Label ID="Label10" runat="server" Text="Email" ></asp:Label>
			</td>
			<td>
				<asp:TextBox ID="TxtEmail" runat="server" Height="28px" Width="200px"></asp:TextBox>
				<asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ErrorMessage="*" ForeColor="Red"
					ControlToValidate="TxtEmail" SetFocusOnError="true" Display="Dynamic"></asp:RequiredFieldValidator>
				<asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" 
					ErrorMessage ="Invalid Email Formet" 
				ControlToValidate="TxtEmail" SetFocusOnError="true" Display="Dynamic" 
				ForeColor="Red" ValidationExpression="\w+([-+.]\w+)*@\w+([-.]\w+)*"></asp:RegularExpressionValidator>
			</td>
		
		</tr>
		<tr>
			<td style="width:50%">
				<asp:Label ID="Label12" runat="server" Text="Amount"></asp:Label>
			</td>
			<td>
				<asp:TextBox ID="txtAmount" runat="server" Height="28px" Width="200px"></asp:TextBox>
				<asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ErrorMessage="*" ForeColor="Red"
					ControlToValidate="TxtAmount" SetFocusOnError="true" Display="Dynamic"></asp:RequiredFieldValidator>
			</td>
		</tr>
		<tr>
		     <td align="center">
				 <asp:Button ID="btnRegister" runat="server" Text="Submit" Height="28px" onclick="btnRegister_Click" Width="95px"/>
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
