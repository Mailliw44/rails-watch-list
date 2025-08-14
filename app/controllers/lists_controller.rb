class ListsController < ApplicationController
  def index
    @lists = List.all
  end

  def show
    @lists = List.find(params[:id])
  end

  def new
    @lists = List.new
  end

  def create
    @lists = List.find(params[:id])
    if @lists.save!
      redirect_to list_path(list)
    else
      render :new
    end
  end
  
  private

  def list_params
    params.require(:list).permit(:name)
  end
end
