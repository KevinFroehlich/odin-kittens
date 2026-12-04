class KittensController < ApplicationController
  def index
    @kittens = Kitten.all
    respond_to do |format|
        format.html
        format.xml  { render xml: @kittens }
        format.json { render json: @kittens }
      end
  end

  def show
    @kitten = Kitten.find(params[:id])
      respond_to do |format|
        format.html
        format.xml  { render xml: @kitten }
        format.json { render json: @kitten }
      end
  end

  def new
    @kitten = Kitten.new
  end

  def create
    @kitten = Kitten.new(kitten_params)
    if @kitten.save
      flash[:congratulations] = "Congrats for creating a new Kitten!"
      redirect_to kittens_path
    else
      flash.now[:failure] = "Your paws must've slipped! You typed something wrong while creating your kitten!"
      render :new, status: :unprocessable_entity
    end
  end
  def edit
    @kitten = Kitten.find(params[:id])
  end

  def update
    @kitten = Kitten.find(params[:id])
    if @kitten.update(kitten_params)
      flash[:congratulations] = "Congrats! Kitten successfully updated!"
      redirect_to @kitten
    else
      flash.now[:failure] = "Holy moley, try updating this cute kitten one more time!"
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @kitten = Kitten.find(params[:id])
    @kitten.destroy
    flash[:congratulations] = "Congrats! Kitten successfully destroyed!"
    redirect_to root_path, status: :see_other
  end

  private
  def kitten_params
    params.expect(kitten: [ :name, :age, :cuteness, :softness ])
  end
end
