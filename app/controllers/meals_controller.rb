class MealsController < ApplicationController
  def index
    query = params[:query]
    if query.present?
      # Perform search based on the query, and set @meals to an empty array if no results are found
      @meals = Meal.search(query) || []  # If the search returns nil, fallback to an empty array
      if @meals.empty?
        # Flash an alert if no meals were found based on the query
        flash.now[:alert] = "No meals found with that name."
      end
    else
      # If no query is present, set @meals to an empty array
      @meals = [] 
    end
  end

  def show
    begin
      id = params[:id]
      # Attempt to find the meal by id
      @meal = Meal.find(id)
    rescue ActiveRecord::RecordNotFound
      # Flash an alert and redirect to the meals list if the meal is not found
      flash[:alert] = "Meal not found."
      redirect_to meals_path
    end
  end
end