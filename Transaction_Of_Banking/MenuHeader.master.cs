using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Transaction_Of_Banking
{
	public partial class MenuHeader : System.Web.UI.MasterPage
	{
		
		protected void Page_Load(object sender, EventArgs e)
		{
			if (!IsPostBack)
			{
				if (Session["userId"] != null)
				{
					Utils utils = new Utils();
					lbBalance.Text = utils.accountBalance(Convert.ToInt32(Session["userId"])).ToString();
				}
			}
		}

		protected void BtnLogout_Click(object sender, EventArgs e)
		{
			Session.Abandon();
			Response.Redirect("Login.aspx");
		}
	}
}