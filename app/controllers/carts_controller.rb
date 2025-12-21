class CartsController < ApplicationController
  before_action :authenticate_user!
  
  def show
    @cart = current_user.cart || Cart.create(user: current_user)
    @cart_items = @cart.cart_items.includes(:product)
  end
  
  def add_item
    product = Product.find(params[:product_id])
    @cart = current_user.cart || Cart.create(user: current_user)
    
    cart_item = @cart.cart_items.find_or_initialize_by(product_id: product.id)
    
    if cart_item.persisted?
      cart_item.quantity += 1
    else
      cart_item.quantity = 1
    end
    
    if cart_item.save
      redirect_to cart_path, notice: 'Товар добавлен в корзину!'
    else
      redirect_to product_path(product), alert: 'Ошибка добавления товара'
    end
  end
  
  def update_quantity  # Обратите внимание на имя метода!
    @cart = current_user.cart
    cart_item = @cart.cart_items.find(params[:id])
    
    if cart_item.update(quantity: params[:quantity])
      redirect_to cart_path, notice: 'Количество обновлено'
    else
      redirect_to cart_path, alert: 'Ошибка обновления'
    end
  end
  
  def remove_item
    @cart = current_user.cart
    cart_item = @cart.cart_items.find(params[:id])
    cart_item.destroy
    redirect_to cart_path, notice: 'Товар удален из корзины'
  end
end