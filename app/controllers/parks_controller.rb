class ParksController < ApplicationController
  # '/parks/1'
  def show
    @park = Park.find(params[:id])
    @dinosaur = Dinosaur.new # for the dinosaur form
  end
end
