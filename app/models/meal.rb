class Meal
  include HTTParty
  base_uri "www.themealdb.com/api/json/v1/1"

  def self.search(query)
    response = get("/search.php?s=#{query}")
    if response.success?
      response.parsed_response["meals"]
    else
      []
    end
  end

  def self.find(id)
    response = get("/lookup.php?i=#{id}")
    if response.success?
      response.parsed_response["meals"].first
    else
      nil
    end
  end
end