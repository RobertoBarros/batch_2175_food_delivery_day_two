class Router
  def initialize(meals_controller, customers_controller, sessions_controller, orders_controller)
    @meals_controller = meals_controller
    @customers_controller = customers_controller
    @sessions_controller = sessions_controller
    @orders_controller = orders_controller
  end

  def run

    @employee = @sessions_controller.login

    loop do
      print_actions_manager if @employee.manager?
      print_actions_rider if @employee.rider?
      action = gets.chomp.to_i
      dispatch_manager(action) if @employee.manager?
      dispatch_rider(action) if @employee.rider?
    end
  end

  private

  def print_actions_manager
    puts "------------------------"
    puts "1. Create Meal"
    puts "2. List all meals"
    puts "------------------------"
    puts "3. Create Customer"
    puts "4. List all customers"
    puts "------------------------"
    puts "5. Create Order"
    puts "6. List Undelivered Orders"
    puts "------------------------"
    puts "Enter option:"
  end

  def print_actions_rider
    puts "------------------------"
    puts "1. List my Undelivered orders"
    puts "2. Mark order as delivered"
    puts "------------------------"
    puts "Enter option:"
  end


  def dispatch_manager(action)
    case action
    when 1 then @meals_controller.add
    when 2 then @meals_controller.list
    when 3 then @customers_controller.add
    when 4 then @customers_controller.list
    when 5 then @orders_controller.add
    when 6 then @orders_controller.list_undelivered_orders
    else
      puts "Invalid Option"
    end
  end

  def dispatch_rider(action)
    case action
    when 1 then @orders_controller.list_my_orders(@employee)
    when 2 then @orders_controller.mark_as_delivered(@employee)
    else
      puts "Invalid Option"
    end
  end


end
