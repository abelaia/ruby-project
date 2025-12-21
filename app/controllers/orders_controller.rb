class OrdersController < ApplicationController
  before_action :authenticate_user!
  before_action :check_cart, only: [:new, :create]
  
  def new
    @order = current_user.orders.new
    @cart = current_user.cart
  end
  
  def create
    @order = current_user.orders.new(order_params)
    @cart = current_user.cart
    
    ActiveRecord::Base.transaction do
      @order.total = @cart.total_price
      
      if @order.save
        # Создаем OrderItems из корзины
        @cart.cart_items.each do |item|
          @order.order_items.create(
            product: item.product,
            quantity: item.quantity,
            price: item.product.price
          )
        end
        
        # Очищаем корзину
        @cart.cart_items.destroy_all
        
        # Отправляем email пользователю
        OrderMailer.order_confirmation(@order).deliver_later
        
        # Отправляем email администратору (опционально)
        # OrderMailer.admin_order_notification(@order).deliver_later
        
        redirect_to @order, notice: "Заказ успешно создан! На вашу почту отправлено подтверждение."
      else
        render :new
      end
    end
  end
  
  def index
    @orders = current_user.orders.order(created_at: :desc)
  end
  
  def show
    @order = current_user.orders.find(params[:id])
  end
  
  private
  
  def check_cart
    @cart = current_user.cart
    if @cart.nil? || @cart.cart_items.empty?
      redirect_to cart_path, alert: "Корзина пуста"
    end
  end
  
  def order_params
    params.require(:order).permit(:address, :phone, :comment)
  end
end