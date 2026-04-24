using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace RegistrationADO
{
    public partial class RegistrationFormusingado : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection("Data Source=ANSHUCHOTU\\SQLEXPRESS;Initial Catalog=RegisterDB;Integrated Security=True");
            con.Open();
            SqlCommand cmd = new SqlCommand("insert into Register values('" + txtfname.Text + "','" + txtlname.Text + "','" + txtmbl.Text + "','" + txtemail + "')", con);
            cmd.ExecuteNonQuery();
            Response.Write("Registered successfully");
            con.Close();
        }
    }
}