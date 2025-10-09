class ProductsController < ApplicationController
  def index
    @products = Product.find(params[:id])
  end
end
