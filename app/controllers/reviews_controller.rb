class ReviewsController < ApplicationController
  before_action :authenticate_student!
  before_action :set_course
  before_action :check_enrollment

  def new
    @review = @course.reviews.new
  end

  def create
    @review = @course.reviews.new(review_params)
    @review.student = current_student

    if @review.save
      redirect_to course_path(@course), notice: "Review added!"
    else
      render :new
    end
  end

  def destroy
    @review = @course.reviews.find(params[:id])

    if @review.student == current_student
      @review.destroy
      redirect_to course_path(@course), notice: "Deleted!"
    else
      redirect_to course_path(@course), alert: "Not authorized"
    end
  end

  private

  def set_course
    @course = Course.find(params[:course_id])
  end

  def check_enrollment
    unless current_student.courses.include?(@course)
      redirect_to course_path(@course), alert: "You must enroll before reviewing."
    end
  end
  
  def review_params
    params.require(:review).permit(:rating, :content)
  end
end