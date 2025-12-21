class ProductsController < ApplicationController
  def index
    # Базовый запрос
    @products = Product.includes(:category).all
    
    # Фильтрация по категории
    if params[:category_id].present?
      @products = @products.where(category_id: params[:category_id])
    end
    
    # Сортировка
    case params[:sort]
    when 'price_asc'
      @products = @products.order(price: :asc)
    when 'price_desc'
      @products = @products.order(price: :desc)
    when 'newest'
      @products = @products.order(created_at: :desc)
    when 'popular'
      # Здесь можно добавить логику популярности
      @products = @products.order(stock_quantity: :desc)
    else
      @products = @products.order(created_at: :desc)
    end
    
    # Получаем все категории для фильтров
    @categories = Category.all
  end
  
  def show
    @product = Product.find(params[:id])
    @related_products = @product.category.products.where.not(id: @product.id).limit(4)
  end
  
  private
  
  def product_params
    params.require(:product).permit(:name, :price, :sku, :stock_quantity, :category_id, :description, :image_url)
  end
end