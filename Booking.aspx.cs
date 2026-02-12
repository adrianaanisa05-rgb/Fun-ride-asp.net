using System;
using System.Web.UI.WebControls;

namespace FunRide
{
    public partial class WebForm2 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            
        }

        protected void Calculate_Click(object sender, EventArgs e)
        {
            // calculate family 
            int quantity;
            if (int.TryParse(QuantityFamily.Text, out quantity))
            {
                int price = int.Parse(chkFamilyRides.SelectedValue);
                int total = quantity * price;
                TextBox1.ForeColor = System.Drawing.Color.Black;
                TextBox1.Text = total.ToString();
            }
            else
            {
                TextBox1.ForeColor = System.Drawing.Color.Red;
                TextBox1.Text = "Please enter number";
            }
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            // calculate kiddie 
            int quantity;
            if (int.TryParse(QuantityKiddie.Text, out quantity))
            {
                int price = int.Parse(chkKiddieRides.SelectedValue);
                int total = quantity * price;
                TextBox2.ForeColor = System.Drawing.Color.Black;
                TextBox2.Text = total.ToString();
            }
            else
            {
                TextBox2.ForeColor= System.Drawing.Color.Red;
                TextBox2.Text = "Please enter number";
            }

        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            // calculate adult
            int quantity;
            if (int.TryParse(QuantityAdult.Text, out quantity))
            {
                int price = int.Parse(chkAdultRides.SelectedValue);
                int total = quantity * price;
                TextBox3.ForeColor = System.Drawing.Color.Black;
                TextBox3.Text = total.ToString();
            }
            else
            {
                TextBox3.ForeColor = System.Drawing.Color.Red;
                TextBox3.Text = "Please enter number";
            }

        }
        protected void Clear_Click(object sender, EventArgs e)
        {
            
            QuantityFamily.Text = string.Empty;
            QuantityKiddie.Text = string.Empty;
            QuantityAdult.Text = string.Empty;           
            
            chkFamilyRides.SelectedIndex = -1;
            chkKiddieRides.SelectedIndex = -1;
            chkAdultRides.SelectedIndex = -1;

            TextBox1.Text = string.Empty;
            TextBox2.Text = string.Empty;
            TextBox3.Text = string.Empty;
        }


        private decimal CalculateFamilyRides()
        {
            // value dropdown

            //family
            return decimal.Parse(chkFamilyRides.SelectedValue);
        }

        private decimal CalculateKiddieRides()
        {
            //kiddie
            return decimal.Parse(chkKiddieRides.SelectedValue);
        }

        private decimal CalculateAdultRides()
        {
            // adult
            return decimal.Parse(chkAdultRides.SelectedValue);
        }
    }
}