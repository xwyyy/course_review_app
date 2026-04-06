class Api::CoursesController < ApplicationController
  def index
    courses = Course.all
    render json: courses, include: :teacher, status: :ok
  end

  def show
    course = Course.find(params[:id])
    render json: course, include: [:teacher, :reviews], status: :ok
  end
end