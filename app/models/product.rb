class Product < ApplicationRecord
  belongs_to :category
  validates :name, presence: true
  validates :price, presence: true, numericality: { greater_than: 0 }
  validates :sku, presence: true, uniqueness: true
  validates :stock_quantity, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
  def display_image
    image_url.presence || default_image
  end
  
  def formatted_price
    "₽#{price.to_i}"
  end
  
  def in_stock?
    stock_quantity > 0
  end
  
  private
  
  def default_image
    # Ссылки на Unsplash в зависимости от категории
    case category&.name&.downcase
    when /диван/
      "https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=400&h=300&fit=crop&auto=format"
    when /кресл/
      "https://images.unsplash.com/photo-1598300042247-d088f8ab3a91?w=400&h=300&fit=crop"
    when /стол/
      "https://images.unsplash.com/photo-1567538096630-e0c55bd6374c?w=400&h=300&fit=crop"
    when /стул/
      "https://images.unsplash.com/photo-1503602642458-232111445657?w=400&h=300&fit=crop"
    when /кроват/
      "https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?w=400&h=300&fit=crop"
    else
      "https://images.unsplash.com/photo-1556228453-efd6c1ff04f6?w=400&h=300&fit=crop"
    end
  end
end