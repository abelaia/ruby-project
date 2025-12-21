class PagesController < ApplicationController
  def home
    @featured_products = Product.where(featured: true).limit(4)
    @categories = Category.all.limit(6)
  end
  
  def about
  end
end
