using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Transaction_Of_Banking
{
	public partial class MobileTopUp : System.Web.UI.Page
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
			cmd = new SqlCommand(@"Insert into MobileTopUp(UserAccount, Operator, MobileNo,Paid, Amount, Remarks)values
              (@UserAccount, @Operator, @MobileNo,@Paid, @Amount, @Remarks)", con);
			cmd.Parameters.AddWithValue("@UserAccount", ddlUserAccount.SelectedValue);
			cmd.Parameters.AddWithValue("@Operator", RadioOperator.SelectedValue);
			cmd.Parameters.AddWithValue("@MobileNo", TxtMobileNo.Text.Trim());
			cmd.Parameters.AddWithValue("@Paid", RadioPaid.SelectedValue);
			cmd.Parameters.AddWithValue("@Amount", TxtAmount.Text.Trim());
			cmd.Parameters.AddWithValue("@Remarks", txtRemarks.Text.Trim());

			try
			{
				con.Open();
				int r = cmd.ExecuteNonQuery();
				if (r > 0)
				{
					Response.Redirect("MobileConfirmOTP.aspx", false);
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
			Response.Redirect("OtherBankTransaction.aspx");
		}
	}
}