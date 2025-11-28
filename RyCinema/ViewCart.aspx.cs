using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace RyCinema
{
    public partial class ViewCart : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCart();
            }
        }

        private void LoadCart()
        {
            string connStr = System.Configuration.ConfigurationManager.ConnectionStrings["MoviesConnectionString5"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT Titles, MoviePrice, Quantity, Subtotal, MovieCode FROM Cart";

                using (SqlDataAdapter da = new SqlDataAdapter(query, con))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    GridView1.DataSource = dt;
                    GridView1.DataBind();
                }
            }
        }


        protected void btnRemove_Click(object sender, EventArgs e)
        {
            Button btn = (Button)sender;
            string movieCode = btn.CommandArgument;

            string connStr = System.Configuration.ConfigurationManager.ConnectionStrings["MoviesConnectionString5"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "DELETE FROM Cart WHERE MovieCode = @MovieCode";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@MovieCode", movieCode);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }

            LoadCart(); // Refresh GridView
        }



        protected void btnCheckout_Click(object sender, EventArgs e)
        {
            Response.Redirect("PaymentPage.aspx");
        }
    }
}
