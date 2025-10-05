using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Transaction_Of_Banking
{
	public partial class Beneficiary : System.Web.UI.Page
	{
		SqlConnection con;
		SqlCommand cmd;
		SqlDataReader reader;
		protected void Page_Load(object sender, EventArgs e)
		{

		}

		protected void btnRegister_Click(object sender, EventArgs e)
		{
			con = new SqlConnection(Common.GetConnectionString());
			cmd = new SqlCommand(@"Insert into BeneficiaryManagement(AccountNo,AccountName,ShortName,TransactionType,BankName,Branch)values
            (@AccountNo,@AccountName,@ShortName,@TransactionType,@BankName,@Branch)", con);
			cmd.Parameters.AddWithValue("@AccountNo", txtAccountNo.Text.Trim());
			cmd.Parameters.AddWithValue("@AccountName", TxtAccountName.Text.Trim());
			cmd.Parameters.AddWithValue("@ShortName",TxtShortName.Text.Trim());
			cmd.Parameters.AddWithValue("@TransactionType", checkTransactionType.SelectedValue);
			cmd.Parameters.AddWithValue("@BankName", TxtBankName.Text.Trim());
			cmd.Parameters.AddWithValue("@Branch", TxtBranch.Text.Trim());
			try
			{
				con.Open();
				int r = cmd.ExecuteNonQuery();
				if (r > 0)
				{
					Response.Redirect("OTPNumber.aspx", false);
				}
				else
				{
					error.InnerText = "Invalid input.";
				}
			}
			catch (Exception ex)
			{
				if (ex.Message.Contains("Violation of UNIQUE KEY constraint"))
				{
					error.InnerText = "User name already exists.";
				}
				else
				{
					Response.Write("<script>alert('Error-" + ex.Message + "');</script>");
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