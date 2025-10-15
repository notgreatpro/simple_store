class ProductsController < ApplicationController
  def index
    # ✅ Step 9: Avoid N+1 by eager loading categories
    @products = Product.includes(:category).all
  end

  def show
    # Shows a single product with its category
    @product = Product.find(params[:id])
  end
end
