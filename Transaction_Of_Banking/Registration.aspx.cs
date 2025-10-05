using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Transaction_Of_Banking
{
	public partial class Registration : System.Web.UI.Page
	{
		SqlConnection con;
		SqlCommand cmd;
		SqlDataReader reader;

		public object TxtUserName { get; private set; }

		protected void Page_Load(object sender, EventArgs e)
		{
			if (!IsPostBack)
			{
				lbAccountNumber.Text=displayAccountNumber();
			}
		}

		String displayAccountNumber()
		{
			con = new SqlConnection(Common.GetConnectionString());
			cmd = new SqlCommand(@"Select 'ABC20220000'+CAST(MAX(CAST(SUBSTRING(AccountNumber,12,50)AS INT))+1 AS VARCHAR)
             AS AccountNumber from Account",con);
			con.Open();
			reader=cmd.ExecuteReader();
			string AccountNumber = string.Empty;
			while (reader.Read())
			{
				AccountNumber = reader["AccountNumber"].ToString();
			}
			reader.Close();
			con.Close();
			return AccountNumber;
		}

		protected void ddlGender_SelectedIndexChanged(object sender, EventArgs e)
		{

		}

		protected void TxtAddress_TextChanged(object sender, EventArgs e)
		{

		}

		protected void TxtAddress_TextChanged1(object sender, EventArgs e)
		{

		}

		protected void btnRegister_Click(object sender, EventArgs e)
		{
			con =new SqlConnection(Common.GetConnectionString());
			cmd = new SqlCommand(@"Insert into Account(AccountNumber, AccountName, AccountType, UserName,Password,Address, Gender, Mobile, 
				SecurityQuestionId, Answer, Email,Amount)values(@AccountNumber, @AccountName, @AccountType,  @UserName,@Password, @Address, @Gender, @Mobile, 
				@SecurityQuestionId, @Answer, @Email,@Amount)", con);
			cmd.Parameters.AddWithValue("@AccountNumber",lbAccountNumber.Text);
			cmd.Parameters.AddWithValue("@AccountName",TxtAccountName.Text.Trim());
			cmd.Parameters.AddWithValue("@AccountType",lbAccountType.Text);
			cmd.Parameters.AddWithValue("@UserName",TxtUsername.Text.Trim());
			cmd.Parameters.AddWithValue("@Address",TxtAddress.Text.Trim());
			cmd.Parameters.AddWithValue("@Password", TxtPassword.Text.Trim());
			cmd.Parameters.AddWithValue("@Gender", ddlGender.SelectedValue);
			cmd.Parameters.AddWithValue("@Mobile",TxtMobile.Text.Trim());
			cmd.Parameters.AddWithValue("@SecurityQuestionId",ddlSecurityQuestion.SelectedValue);
			cmd.Parameters.AddWithValue("@Answer",TxtAnswer.Text.Trim());
			cmd.Parameters.AddWithValue("@Email",TxtEmail.Text.Trim());
			cmd.Parameters.AddWithValue("@Amount", txtAmount.Text.Trim());
			try
			{
				con.Open();
				int r = cmd.ExecuteNonQuery();
				if (r > 0)
				{
					Response.Redirect("OTP.aspx", false);
				}
				else
				{
					error.InnerText = "Invalid input.";
				}
			}
			catch(Exception ex)
			{
				if(ex.Message.Contains("Violation of UNIQUE KEY constraint"))
				{
					error.InnerText = "User name already exists.";
				}
				else
				{
					Response.Write("<script>alert('Error-"+ ex.Message +"');</script>");
				}
			}
			finally
			{
				con.Close();
			}

		}

		protected void btnCancel_Click(object sender, EventArgs e)
		{
			Response.Redirect("Login.aspx");
		}
	}
}