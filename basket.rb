require 'bigdecimal'
require 'bigdecimal/util'

class Basket
  attr_accessor :products, :delivery_rules, :offers, :items
  def initialize(products, delivery_rules, offers)
    @products = products
    @delivery_rules = delivery_rules
    @offers = offers
    @items = []
  end

  def add(product_code)
    @items << product_code
  end

  def total
  grouped_items = items.group_by(&:itself)
  sub_total = BigDecimal("0")

  grouped_items.each do |code, quantity|
    product = products[code.to_sym]
    count = quantity.count
    price = product[:price].to_d

    if offers[code.to_sym] && offers[code.to_sym][:type] == :buy_one_get_one_half
      full_price = count / 2 + count % 2
      half_price = count / 2

      sub_total += full_price * price
      sub_total += half_price * (price / 2)
    else
      sub_total += count * price
    end
  end

  delivery_charge = delivery_rules.find { |rule| sub_total > rule[:min].to_d }[:cost].to_d
  total_price = sub_total + delivery_charge

  format('$%.2f', total_price.truncate(2)) # You can also use `.round(2)` if preferred
end

end
