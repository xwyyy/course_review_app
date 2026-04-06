class Api::StudentsController < ApplicationController
  skip_before_action :verify_authenticity_token

  before_action :authenticate_student!, only: [:logout]

  def sign_up
    student = Student.new(student_params)
    if student.save
      render json: { message: "Success" }
    else
      render json: { errors: student.errors }
    end
  end

  def login
    student = Student.find_by(email: params[:email])

    if student&.valid_password?(params[:password])
      sign_in(:student, student) 
      render json: { message: "Login success" }
    else
      render json: { error: "Failed" }, status: :unauthorized
    end
  end

  def logout
    sign_out(:student) 
    render json: { message: "Logout success" }
  end

  private
  def student_params
    params.permit(:name, :email, :password, :password_confirmation)
  end
end