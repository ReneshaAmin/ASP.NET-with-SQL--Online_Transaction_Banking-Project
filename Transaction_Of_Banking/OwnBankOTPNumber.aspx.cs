using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Transaction_Of_Banking
{
	public partial class OwnBankOTPNumber : System.Web.UI.Page
	{
		SqlConnection con;
		SqlCommand cmd;
		SqlDataReader reader;
		protected void Page_Load(object sender, EventArgs e)
		{

		}

		protected void btfConfirmPassword_Click(object sender, EventArgs e)
		{
			con = new SqlConnection(Common.GetConnectionString());
			cmd = new SqlCommand(@"Insert into OwnBankOTP(OTP)values (@OTP)", con);
			cmd.Parameters.AddWithValue("@OTP", TxtOTP.Text.Trim());
			try
			{
				con.Open();
				int r = cmd.ExecuteNonQuery();
				if (r > 0)
				{
					Response.Redirect("OwnBankOTP.aspx", false);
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

		protected void htfCancelPassword_Click(object sender, EventArgs e)
		{
			Response.Redirect("OwnBankOTP.aspx", false);
		}
	}
}