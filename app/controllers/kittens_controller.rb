class KittensController < ApplicationController
  before_action :set_kitten, only: [ :show, :edit, :update, :destroy ]

  def index
    @kittens = Kitten.all
  end

  def show
  end

  def new
    @kitten = Kitten.new
  end

def create
  @kitten = Kitten.new(kitten_params)

  if @kitten.save
    redirect_to @kitten, notice: "Kitten successfully created! 🐱"
  else
    flash.now[:alert] = "Error! Your kitten is unacceptable 😾"
    render :new
  end
end

  def edit
  end

def update
  if @kitten.update(kitten_params)
    redirect_to @kitten, notice: "Kitten updated! Still cute? Hopefully."
  else
    flash.now[:alert] = "Update failed. This kitten is a mess."
    render :edit
  end
end

def destroy
  @kitten.destroy
  redirect_to kittens_path, notice: "Kitten deleted. You monster. 😿"
end

  private

  def set_kitten
    @kitten = Kitten.find(params[:id])
  end

  def kitten_params
    params.require(:kitten).permit(:name, :age, :cuteness, :softness)
  end
end
