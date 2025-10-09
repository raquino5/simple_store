class ProductsController < ApplicationController
  def index
    @products = Product.includes(:category).all
  end

  def show
    @products = Product.find(params[:id])
  end
end
