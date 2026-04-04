class ApplicationController < ActionController::Base
  helper_method :current_student

  def current_student
    @current_student ||= Student.find(session[:student_id]) if session[:student_id]
  end

  def require_login
    redirect_to login_path, alert: "Please log in" unless current_student
  end
end