using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace FunRide
{
    public partial class Promotions : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            
        }

        protected void CheckBoxList1_SelectedIndexChanged(object sender, EventArgs e)
        {
            
        }

        protected void Calculate_Click(object sender, EventArgs e)
        {
            // read number  visitors dari textboxes
            int adults, children, seniors, childrenUnder4;
            bool isMembership = chkMembership.Checked;

            // try untuk parse values & handle invalid inputs
            if (!int.TryParse(txtAdults.Text, out adults)) adults = 0;
            if (!int.TryParse(txtChildren.Text, out children)) children = 0;
            if (!int.TryParse(txtSeniors.Text, out seniors)) seniors = 0;
            if (!int.TryParse(txtChildrenUnder4.Text, out childrenUnder4)) childrenUnder4 = 0;

            decimal totalPrice = 0;

            // family [ calculate ]
            foreach (ListItem item in chkAdultRM50.Items)
            {
                if (item.Selected)
                {
                    decimal ridePrice = Convert.ToDecimal(item.Value);

                    if (ridePrice == 70) //  all access pass [adult]
                    {
                        totalPrice += adults * ridePrice;
                    }
                    else if (ridePrice == 35) // child all access pass
                    {
                        totalPrice += children * ridePrice;
                    }
                    else if (ridePrice == 50) // limited rides 5 rides je untuk adult
                    {
                        totalPrice += adults * ridePrice;
                    }
                    else if (ridePrice == 25) //  same like adult [ children ]
                    {
                        totalPrice += children * ridePrice;
                    }
                    else if (ridePrice == 15) // single ride [ adult ]
                    {
                        totalPrice += adults * ridePrice;
                    }
                    else if (ridePrice == 10) //  single ride [ children ]
                    {
                        totalPrice += children * ridePrice;
                    }
                }
            }

            // Calculate = kiddie 
            foreach (ListItem item in CheckBoxList1.Items)
            {
                if (item.Selected)
                {
                    decimal ridePrice = Convert.ToDecimal(item.Value);
                    if (ridePrice == 30) // all rides 
                    {
                        totalPrice += (children + adults) * ridePrice;
                    }
                    else if (ridePrice == 10) // one type ride 
                    {
                        totalPrice += (children + adults) * ridePrice;
                    }
                }
            }


            // CALCULATE
            //family
            foreach (ListItem item in CheckBoxList2.Items)
            {

                
                if (!int.TryParse(txtAdults.Text, out adults) || adults < 0)
                {
                    TextBox2.Text = "Invalid input for Adults. Please enter a valid number.";
                    TextBox2.ForeColor = System.Drawing.Color.Red;
                    return;
                }

                if (!int.TryParse(txtChildren.Text, out children) || children < 0)
                {
                    TextBox2.Text = "Invalid input for Children. Please enter a valid number.";
                    TextBox2.ForeColor= System.Drawing.Color.Red; 
                    return;
                }

                if (!int.TryParse(txtSeniors.Text, out seniors) || seniors < 0)
                {
                    TextBox2.Text = "Invalid input for Seniors. Please enter a valid number.";
                    TextBox2.ForeColor = System.Drawing.Color.Red;
                    return;
                }

                if (!int.TryParse(txtChildrenUnder4.Text, out childrenUnder4) || childrenUnder4 < 0)
                {
                    TextBox2.ForeColor = System.Drawing.Color.Red;
                    TextBox2.Text = "Invalid input for Children Under 4. Please enter a valid number.";
                    return;
                }
                if (item.Selected)
                {

                    decimal ridePrice = Convert.ToDecimal(item.Value);
                    if (ridePrice == 45) // semua rides
                    {
                        totalPrice += adults * ridePrice;
                    }
                    else if (ridePrice == 15) // one type rides [ adult ]
                    {
                        totalPrice += adults * ridePrice;
                    }
                }
            }

            // promotions & discounts
            // fam pakage  ( at least 2 adults & 2 children)
            if (adults >= 2 && children >= 2)
            {
                totalPrice *= 0.85m; // 15% 
            }

            // sch trips  ( total visitors less than or equal to 25)
            if ((adults + children) >= 25)
            {
                totalPrice *= 0.80m; // 20% 
            }

            // membership discount
            if (isMembership)
            {
                totalPrice *= 0.75m; // 25% 
            }

            // free rides [ children under 4 & senior ]
            int totalVisitors = adults + children + seniors;
            if (totalVisitors > 0)
            {
                // children " 4
                totalPrice -= childrenUnder4 * 10; 

                // senior
                totalPrice -= seniors * 10; 
            }

            // total price
            TextBox2.Text = "Total Price: RM " + totalPrice.ToString("0.00");
        }
            protected void Clear_Click(object sender, EventArgs e)
            {
                txtAdults.Text = string.Empty;
                txtChildren.Text = string.Empty;
                txtSeniors.Text = string.Empty;
                txtChildrenUnder4.Text = string.Empty;
 
                chkMembership.Checked = false; //uncheck
                TextBox2.Text = string.Empty;

                foreach (ListItem item in chkAdultRM50.Items) // unselect items in membership

                {
                    item.Selected = false;
                }

                foreach (ListItem item in CheckBoxList1.Items)
                {
                    item.Selected = false;
                }

                foreach (ListItem item in CheckBoxList2.Items)
                {
                    item.Selected = false;
                }
            }

        }
    }

