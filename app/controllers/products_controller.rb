class ProductsController < ApplicationController
  before_action :set_product, only: %i[ show edit update destroy]  #ovaj kod menja da ne ponavljam isti kod, stavio sam ga
  #pod komentarom dole ispod da bi znao gde to utice na kodu
  allow_unauthenticated_access only: %i[index show]  # dopustam pregled ovim stranicama svim korisnicima
  def index
     @products = Product.all
  end

  def show
    #@product = Product.find(params[:id])
  end

  def new
    @product = Product.new
  end

  def create
    @product = Product.new(product_params)
    if @product.save
      redirect_to @product
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    # @product = Product.find(params[:id])
  end

  def update
    #@product = Product.find(params[:id])
    if @product.update(product_params)
      redirect_to @product
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @product.destroy
    redirect_to products_path
  end

  private
    def set_product
      @product = Product.find(params[:id])
    end

  private
    def product_params
      # params.except(product: [ :name ])  ovako je na sajtu, ali sam ga zamenio ispod ovim kodom i proradio je , inace je pravi gresku
      params.require(:product).permit(:name, :description, :featured_image)
    end
end
