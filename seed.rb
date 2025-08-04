# data.rb
PRODUCTS = {
  'B01': { name: 'Blue Widget',  price: 7.95 },
  'G01': { name: 'Green Widget', price: 24.95 },
  'R01': { name: 'Red Widget',   price: 32.95 }
}

DELIVERY_RULES = [
  { min: 90.00, cost: 0.0 },
  { min: 50.00, cost: 2.95 },
  { min: 0.00,  cost: 4.95 }
]

OFFERS = {
  'R01': { type: :buy_one_get_one_half }
}
