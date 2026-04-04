class StudentsController < ApplicationController
  def new
    @student = Student.new
  end

  def create
    @student = Student.new(student_params)

    if @student.save
      session[:student_id] = @student.id
      redirect_to courses_path, notice: "Account created!"
    else
      render :new
    end
  end

  private

  def student_params
    params.require(:student).permit(:name, :email, :password)
  end
end