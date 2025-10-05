using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Transaction_Of_Banking
{
	public partial class confirmWithOTP : System.Web.UI.Page
	{
		SqlConnection con;
		SqlCommand cmd;
		SqlDataReader reader;
		protected void Page_Load(object sender, EventArgs e)
		{

		}

		protected void btfConfirmPassword_Click(object sender, EventArgs e)
		{
			Response.Redirect("Login.aspx");
		}

		protected void htfCancelPassword_Click(object sender, EventArgs e)
		{
			Response.Redirect("OTP.aspx");
		}
	}
}