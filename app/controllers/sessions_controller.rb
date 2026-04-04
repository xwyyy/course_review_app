class SessionsController < ApplicationController

  def new
  end

  def create
    student = Student.find_by(email: params[:email])

    if student && student.authenticate(params[:password])
      session[:student_id] = student.id
      redirect_to courses_path, notice: "Logged in!"
    else
      flash.now[:alert] = "Invalid email or password"
      render :new
    end
  end

  def destroy
    session[:student_id] = nil
    redirect_to login_path, notice: "Logged out!"
  end
end