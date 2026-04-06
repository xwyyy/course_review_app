class EnrollmentsController < ApplicationController
  before_action :authenticate_student!

  def create
    course = Course.find(params[:course_id])
    enrollment = current_student.enrollments.new(course: course)

    if enrollment.save
      redirect_to course_path(course), notice: "You are enrolled. You can add a review below."
    elsif enrollment.errors.of_kind?(:student_id, :taken)
      redirect_to course_path(course), notice: "You are already enrolled in this course."
    else
      redirect_to course_path(course), alert: enrollment.errors.full_messages.to_sentence
    end
  end

  def destroy
    enrollment = Enrollment.find(params[:id])
    enrollment.destroy

    redirect_to courses_path
  end
end