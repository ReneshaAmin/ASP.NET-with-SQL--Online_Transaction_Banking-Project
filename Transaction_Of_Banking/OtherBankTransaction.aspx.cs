using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data;

namespace Transaction_Of_Banking
{
	public partial class OtherBankTransaction : System.Web.UI.Page
	{
		SqlConnection con;
		SqlCommand cmd;
		SqlDataAdapter sda;
		DataTable dt;
		SqlDataReader dr;
		SqlTransaction transaction = null;

		protected void Page_Load(object sender, EventArgs e)
		{

			if (!IsPostBack)
			{
				if (Session["userId"] == null)
				{
					Response.Redirect("Login.aspx");

				}
				getAccountNumber();
			}
		}
		void getAccountNumber()
		{
			try
			{
				con = new SqlConnection(Common.GetConnectionString());
				cmd = new SqlCommand(@"Select AccountId, AccountNumber from Account where AccountId!= @AccountId", con);
				cmd.Parameters.AddWithValue("@AccountId", Session["userId"]);
				sda = new SqlDataAdapter(cmd);
				dt = new DataTable();
				sda.Fill(dt);
				ddlUserAccount.DataSource = dt;
				ddlUserAccount.DataTextField = "AccountNumber";
				ddlUserAccount.DataValueField = "AccountId";
				ddlUserAccount.DataBind();

			}
			catch (Exception ex)
			{
				Response.Write("<script>alert('Error-" + ex.Message + "');</script>");
			}
		}




		protected void Bttseand_Click(object sender, EventArgs e)
		{
			if (Session["userId"] != null)
			{

				con = new SqlConnection(Common.GetConnectionString());
				con.Open();
				try
				{

					int r = 0;
					Utils utils = new Utils();
					int balanceAmount = utils.accountBalance(Convert.ToInt32(Session["userId"]));
					if (Convert.ToInt32(TxtAmount.Text.Trim()) <= balanceAmount)
					{
						transaction = con.BeginTransaction();
						cmd = new SqlCommand(@"Insert into [Transaction](SenderAccountId,ReceiverAccountId, BeneficiaryAccount, BankName, Branch, RoutingNo, Amount, Remarks)values
					   (@SenderAccountId,@ReceiverAccountId, @BeneficiaryAccount,@BankName, @Branch, @RoutingNo, @Amount,@Remarks)", con,transaction);
						cmd.Parameters.AddWithValue("@SenderAccountId", Session["userId"]);
						cmd.Parameters.AddWithValue("@ReceiverAccountId", ddlUserAccount.SelectedValue);
						cmd.Parameters.AddWithValue("@BeneficiaryAccount", ddlBeneficiaryAccount.SelectedValue);
						cmd.Parameters.AddWithValue("@BankName", txtBankName.Text.Trim());
						cmd.Parameters.AddWithValue("@Branch", TxtBranch.Text.Trim());
						cmd.Parameters.AddWithValue("@RoutingNo", TxtRoutingNo.Text.Trim());
						cmd.Parameters.AddWithValue("@Amount", TxtAmount.Text.Trim());
						cmd.Parameters.AddWithValue("@Remarks", txtRemarks.Text.Trim());
						r = cmd.ExecuteNonQuery();

						UpdateSenderAccountBalance(Convert.ToInt32(Session["userId"]), balanceAmount, Convert.ToInt32(TxtAmount.Text.Trim()), con, transaction);

						UpdateReceiverAccountBalance(Convert.ToInt32(ddlUserAccount.SelectedValue), Convert.ToInt32(TxtAmount.Text.Trim()), con, transaction);
						transaction.Commit();
						r = 1;
						if (r > 0)
						{
							Response.Redirect("Login.aspx", false);
						}
						else
						{
							error.InnerText = "Invalid input.";
						}
					}
					else
					{
						error.InnerText = "Invalid input.";
					}
				}
				catch (Exception ex)
				{

					
						transaction.Rollback();

					
						Response.Write("<script>alert('Error-" + ex.Message + "');</script>");
					
					
				}
				finally
				{
					con.Close();
				}
			}
		}

		void UpdateSenderAccountBalance(int _senderId, int _dbAmount, int _amount, SqlConnection sqlConnection, SqlTransaction sqlTransaction)
		{
			try
			{
				if (_dbAmount >= _amount)
				{
					_dbAmount -=  _amount;
					cmd = new SqlCommand("Update Account set  Amount=@Amount where AccountId=@AccountId", sqlConnection, sqlTransaction);
					cmd.Parameters.AddWithValue("@Amount", _dbAmount);
					cmd.Parameters.AddWithValue("@AccountId", _senderId);
					cmd.ExecuteNonQuery();

				}
			}
			catch (Exception ex)
			{
				Response.Write("<script>alert('Error-" + ex.Message + "');</script>");
			}
		}
		void UpdateReceiverAccountBalance(int _receiverId, int _amount, SqlConnection sqlConnection, SqlTransaction sqlTransaction)
		{
			int _dbAmount = 0;
			
					cmd = new SqlCommand("Update Account from  Amount where  AccountId=@AccountId", sqlConnection, sqlTransaction);
					cmd.Parameters.AddWithValue("@AccountId", _receiverId);
				

			try
			{
				dr = cmd.ExecuteReader();
				while (dr.Read())
				{

					_dbAmount = (int)dr["Amount"];
					_dbAmount = _dbAmount + _amount;
					cmd = new SqlCommand("Update Account set  Amount=@Amount where AccountId=@AccountId", sqlConnection, sqlTransaction);
					cmd.Parameters.AddWithValue("@Amount", _dbAmount);
					cmd.Parameters.AddWithValue("@AccountId", _receiverId);
					cmd.ExecuteNonQuery();

				}
				dr.Close();
			}
			
			catch (Exception ex)
			{
				Response.Write("<script>alert('Error-" + ex.Message + "');</script>");
			}
		}

		protected void ButCancel_Click(object sender, EventArgs e)
		{
			Response.Redirect("PerfromTransaction.aspx");
		}
	}
}

	
		