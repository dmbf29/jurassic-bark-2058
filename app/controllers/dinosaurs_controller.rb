class DinosaursController < ApplicationController
  # '/parks/1/dinosaurs/new'
  def new
    # only for the form
    @park = Park.find(params[:park_id])
    @dinosaur = Dinosaur.new
  end

  # we can get here from a url, only the form
  # post parks/1/dinosaurs
  def create
    @park = Park.find(params[:park_id])
    @dinosaur = Dinosaur.new(dinosaur_params)
    @dinosaur.park = @park
    if @dinosaur.save
      redirect_to park_path(@park)
    else
      render 'new', status: :unprocessable_entity
    end
  end

  # we need to click a button
  def destroy
    @dinosaur = Dinosaur.find(params[:id])
    @dinosaur.destroy
    redirect_to park_path(@dinosaur.park), status: :see_other
  end

  private

  def dinosaur_params
    params.require(:dinosaur).permit(:name, :image_url)
  end
end
