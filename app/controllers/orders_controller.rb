require_relative '../views/orders_view'

class OrdersController
  def initialize(meal_repository, customer_repository, employee_repository, order_repository)
    @meal_repository = meal_repository
    @customer_repository = customer_repository
    @employee_repository = employee_repository
    @order_repository = order_repository

    @view = OrdersView.new
    @meals_view = MealsView.new
    @customers_view = CustomersView.new
  end

  def add
    # Listar e selecionar um Meal
    meals = @meal_repository.all
    @meals_view.display(meals)
    index = @view.ask_index
    meal = meals[index]

    # Listar e selecionar um Customer
    customers = @customer_repository.all
    @customers_view.display(customers)
    index = @view.ask_index
    customer = customers[index]

    # Listar e selecionar os employees do role rider
    employees = @employee_repository.all_riders
    @view.display_riders(employees)
    index = @view.ask_index
    employee = employees[index]

    # Criar uma nova instancia de order
    order = Order.new(meal:, customer:, employee:)

    # Adicionar ao repository
    @order_repository.create(order)

  end

  def list_undelivered_orders
    # obter as orders nao entregues
    orders = @order_repository.undelivered_orders
    # listar as orders
    @view.display(orders)
  end

  def list_my_orders(employee)
    # Obter orders nao entregues do employee
    orders = @order_repository.undelivered_orders.select { |order| order.employee.id == employee.id }

    # Lista as orders
    @view.display(orders)
  end

  def mark_as_delivered(employee)
    # Obter orders nao entregues do employee
    orders = @order_repository.undelivered_orders.select { |order| order.employee.id == employee.id }

    # Lista as orders
    @view.display(orders)

    # Perguntar qual a order para marcar como entregue
    index = @view.ask_index
    order = orders[index]

    # marcar como entregue
    @order_repository.mark_as_delivered(order)
  end

end
