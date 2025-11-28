require_relative "../views/meals_view"

class MealsController
  def initialize(meal_repository)
    @meal_repository = meal_repository
    @view = MealsView.new
  end

  def add
    # 1. Perguntar o nome do meal
    name = @view.ask_name

    # 2. Perguntar o preço do meal
    price = @view.ask_price

    # 3. Criar uma instância do meal
    meal = Meal.new(name:, price:)

    # 4. Adicionar o meal ao repository de meal
    @meal_repository.create(meal)
  end

  def list
    # 1. Recuperar todas as instâncias de meals
    meals = @meal_repository.all

    # 2. Mandar a view listar
    @view.display(meals)
  end
end
