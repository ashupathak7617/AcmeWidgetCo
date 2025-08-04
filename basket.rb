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
    sub_total = 0.0

    grouped_items.each do |code, quantity|
      product =products[code.to_sym]
      count = quantity.count
      if offers[code.to_sym] &&  offers[code.to_sym][:type] == :buy_one_get_one_half

        full_price = count / 2 + count % 2
        half_price  = count / 2

        sub_total += full_price * product[:price]
        sub_total += half_price * (product[:price] / 2.0)
      else
        sub_total += count * product[:price]
      end
    end

    delivery_charges =delivery_rules.find{|rule| sub_total > rule[:min]}[:cost]
    total_price = sub_total + delivery_charges
    format('$%.2f', total_price.round(2))
  end
end
