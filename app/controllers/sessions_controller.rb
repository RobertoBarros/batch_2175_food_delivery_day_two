require_relative "../views/sessions_view"

class SessionsController
  def initialize(employee_repository)
    @employee_repository = employee_repository
    @view = SessionsView.new
  end

  def login
    # 1. Perguntar o username
    username = @view.ask_username
    # 2. Perguntar o password
    password = @view.ask_password

    # 3. Verificar se o username existe e o password está correto
    employee = @employee_repository.find_by_username(username)
    if employee && employee.password == password
      # retornar o employee
      @view.welcome(employee)
      return employee
    else
      # Refazer o login
      @view.wrong_credentials
      login
    end
    #
  end
end
