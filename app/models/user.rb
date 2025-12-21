class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  
  has_one :cart, dependent: :destroy
  has_many :orders, dependent: :destroy
  
  def cart_or_create
    cart || create_cart
  end
  
  private
  
end