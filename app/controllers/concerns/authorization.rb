# app/controllers/concerns/authorization.rb

module Authorization

  def admin?
    current_user.admin?
  end

  def manager?
    current_user.manager?
  end

  def employee?
    current_user.employee?
  end

end