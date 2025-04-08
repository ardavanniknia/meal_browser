class MealsController < ApplicationController
  def index
    query = params[:query]
    if query.present?
      @meals = Meal.search(query)
    else
      @meals = []
    end
  end

  def show
    id = params[:id]
    @meal = Meal.find(id)
  end
end