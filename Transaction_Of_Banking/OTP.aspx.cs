using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;


namespace Transaction_Of_Banking
{
	public partial class OTP : System.Web.UI.Page
	{
		SqlConnection con;
		SqlCommand cmd;
		SqlDataReader reader;
		protected void Page_Load(object sender, EventArgs e)
		{

		}

		protected void otpLogin_Click(object sender, EventArgs e)
		{
			con = new SqlConnection(Common.GetConnectionString());
			cmd = new SqlCommand(@"Select * from Account where Email= @Email", con);
			cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());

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
					Response.Redirect("confirmWithOTP.aspx", false);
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

		protected void BfbCancel_Click(object sender, EventArgs e)
		{
			Response.Redirect("Registration.aspx");
		}
	}
	
}