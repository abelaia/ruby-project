class OrderItem < ApplicationRecord
  belongs_to :order
  belongs_to :product
  
  validates :quantity, numericality: { greater_than: 0 }
  validates :price, numericality: { greater_than: 0 }
  
  before_save :set_price
  
  def subtotal
    price * quantity
  end
  
  private
  
  def set_price
    self.price = product.price if price.nil? && product.present?
  end
end