using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Transaction_Of_Banking
{
	public partial class ChangePassword : System.Web.UI.Page
	{
		SqlConnection con;
		SqlCommand cmd;
		protected void Page_Load(object sender, EventArgs e)
		{

		}

		protected void btfChangePassword_Click(object sender, EventArgs e)
		{
			if (Session["ForgotPassword"] != null)
			{
				con = new SqlConnection(Common.GetConnectionString());
				cmd = new SqlCommand(@"Update Account set Password= @Password where Username= @Username ", con);
				cmd.Parameters.AddWithValue("@Password", txtNewPassword.Text.Trim());
				cmd.Parameters.AddWithValue("@Username", Session["ForgotPassword"]);
				try
				{
					con.Open();
					int r = cmd.ExecuteNonQuery();
					if (r > 0)
					{
						Response.Redirect("Login.aspx", false);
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
					con.Close();
				}
			}
			else
			{
				Response.Redirect("Login.aspx");
			}
		}

	

	protected void btfCancelPassword_Click(object sender, EventArgs e)
		{
			Response.Redirect("ForgotPassword.aspx");
		}
	}
}