using System;
using System.Configuration;
using System.Data.SqlClient;

namespace RyCinema
{
    public partial class ProductDetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["id"] != null)
                {
                    int id;
                    if (int.TryParse(Request.QueryString["id"], out id))
                    {
                        LoadMovie(id);
                    }
                }
            }
        }

        private void LoadMovie(int id)
        {
            string cs = ConfigurationManager.ConnectionStrings["MoviesConnectionString5"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = @"
            SELECT Id, Titles, Disciption, MoviePrice
            FROM Movies
            WHERE Id = @Id";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@Id", id);

                    con.Open();
                    SqlDataReader rdr = cmd.ExecuteReader();

                    if (rdr.Read())
                    {
                        lblTitle.Text = rdr["Titles"].ToString();
                        lblDescription.Text = rdr["Disciption"].ToString();
                        lblPrice.Text = rdr["MoviePrice"].ToString();

                        switch (id)
                        {
                            case 1:
                                imgMovie.ImageUrl = "images/lilo&StitchMovie.jpg";
                                break;
                            case 2:
                                imgMovie.ImageUrl = "images/JurassicWorldRebirthMovie.jpg";
                                break;
                            case 3:
                                imgMovie.ImageUrl = "images/HowtoTrainYourDragonLiveActionMovie.jpg";
                                break;
                                // Add all other movies here
                        }

                        // Store for Add To Cart
                        ViewState["MovieCode"] = rdr["Id"];
                        ViewState["Titles"] = rdr["Titles"].ToString();
                        ViewState["MoviePrice"] = rdr["MoviePrice"];
                    }
                }
            }
        }


        protected void btnAddToCart_Click(object sender, EventArgs e)
        {
            if (ViewState["MovieCode"] == null) return;

            int movieCode = Convert.ToInt32(ViewState["MovieCode"]);
            string titles = ViewState["Titles"].ToString();
            decimal price = Convert.ToDecimal(ViewState["MoviePrice"]);
            int quantity = 1;
            decimal subtotal = price * quantity;

            string cs = ConfigurationManager.ConnectionStrings["MoviesConnectionString5"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = @"
INSERT INTO Cart (Id, Titles, MoviePrice, MovieCode)
VALUES ((SELECT ISNULL(MAX(Id),0) + 1 FROM Cart), @Titles, @MoviePrice, @MovieCode)";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@MovieCode", movieCode);
                    cmd.Parameters.AddWithValue("@Titles", titles);
                    cmd.Parameters.AddWithValue("@MoviePrice", price);
                    cmd.Parameters.AddWithValue("@Quantity", quantity);
                    cmd.Parameters.AddWithValue("@Subtotal", subtotal);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }

            Response.Redirect("ViewCart.aspx");
        }
    }
}
