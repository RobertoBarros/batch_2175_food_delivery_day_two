require_relative "../views/customers_view"

class CustomersController
  def initialize(customer_repository)
    @customer_repository = customer_repository
    @view = CustomersView.new
  end

  def add
    # 1. Perguntar o nome do customer
    name = @view.ask_name

    # 2. Perguntar o endereço do customer
    address = @view.ask_address

    # 3. Criar uma instância do customer
    customer = Customer.new(name:, address:)

    # 4. Adicionar o customer ao repository de customer
    @customer_repository.create(customer)
  end

  def list
    # 1. Recuperar todas as instâncias de customers
    customers = @customer_repository.all

    # 2. Mandar a view listar
    @view.display(customers)
  end
end
