using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Transaction_Of_Banking
{
	public partial class Login : System.Web.UI.Page
	{
		SqlConnection con;
		SqlCommand cmd;
		SqlDataReader reader;
		protected void Page_Load(object sender, EventArgs e)
		{

		}

		protected void brtRegister_Click(object sender, EventArgs e)
		{
			Response.Redirect("Registration.aspx");
		}

		protected void btnLogin_Click(object sender, EventArgs e)
		{
			con = new SqlConnection(Common.GetConnectionString());
			cmd = new SqlCommand(@"Select * from Account where Username= @UserName and Password=@Password", con);
			cmd.Parameters.AddWithValue("@UserName", TxtUsername.Text.Trim());
			cmd.Parameters.AddWithValue("@Password", TxtPassword.Text.Trim());
			try
			{
				con.Open();
				reader = cmd.ExecuteReader();
				bool isTrue = false;
				while (reader.Read())
				{
					isTrue = true;
					Session["userId"] = reader["AccountId"].ToString();
				}
				if (isTrue)
				{
					Response.Redirect("PerfromTransaction.aspx", false);

				}
				else
				{
					error.InnerText = "Invalid input.";
				}
			}
			catch (Exception ex)
			{

				{
					Response.Write("<script>alert('Error-" + ex.Message + "');</script>");
				}
			}
			finally
			{
				reader.Close();
				con.Close();
			}
		}

		protected void lbForgotPassword_Click(object sender, EventArgs e)
		{
			if (TxtUsername.Text == string.Empty)
			{
				error.InnerText = "invalid input.";
				TxtUsername.Focus();
			}
			else
			{
				Session["forgotPassword"] = TxtUsername.Text.Trim();
				Response.Redirect("ForgotPassword.aspx");
			}
		}
	}
}