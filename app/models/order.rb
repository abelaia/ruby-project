class Order < ApplicationRecord
  belongs_to :user
  has_many :order_items, dependent: :destroy
  has_many :products, through: :order_items
  
  validates :total, numericality: { greater_than: 0 }
  validates :status, presence: true
  validates :address, presence: true
  validates :phone, presence: true
  
  enum :status, {
    pending: 'pending',
    processing: 'processing',
    shipped: 'shipped',
    delivered: 'delivered',
    cancelled: 'cancelled'
  }, default: :pending
  
  after_create :send_order_confirmation_email
  
  def subtotal
    order_items.sum(&:subtotal)
  end
  
  def total_items
    order_items.sum(:quantity)
  end
  
  private
  
  def send_order_confirmation_email
    OrderMailer.order_confirmation(self).deliver_later
  end
end