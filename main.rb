require_relative 'seed'
require_relative 'basket'

products_col_width = 28
price_col_width = 10
horizontal_line = "+#{'-' * products_col_width}+#{'-' * price_col_width}+"
header_format = "| %-#{products_col_width - 2}s | %#{price_col_width - 2}s |"

basket_data = [
  ['B01', 'B01', 'R01', 'R01', 'R01'],
  ['B01', 'G01'],
  ['R01', 'G01'],
  ['R01', 'R01']
]

puts horizontal_line
puts header_format % ['Products', 'Price']
puts horizontal_line

basket_data.each do |items|
  basket = Basket.new(PRODUCTS, DELIVERY_RULES, OFFERS)
  items.each { |code| basket.add(code) }
  product_list = items.join(', ')
  total_price = basket.total
  puts header_format % [product_list, total_price]
  puts horizontal_line
end
