Steps Followed

Created seed.rb

   Defined the list of products with their codes and prices.
   Set up delivery rules
   Defined offer rules(discounts like "buy one get one half off")

Built the Basket class in basket.rb

  Created methods to:
    Add product codes to the basket.
    Calculate subtotal.
    Apply offers.
    Apply delivery rules.
    Return the final total using the total method.

Created main.rb to test the application
  Defined example baskets with specific product codes.
  Printed the results in a table format showing products and their total cost.
  Used simple loops and formatting to keep the output clean.

Verified Output:
  Compared results against the expected totals:

  B01, G01 → $37.85
  R01, R01 → $54.38
  R01, G01 → $60.85
  B01, B01, R01, R01, R01 → $98.28

Formatted Output in a Table
  Used string formatting to align products and price columns:

Run the app using:
  ruby main.rb
