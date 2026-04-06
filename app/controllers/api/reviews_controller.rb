class Api::ReviewsController < ApplicationController
  skip_before_action :verify_authenticity_token
  before_action :authenticate_student!

  def destroy
    review = Review.find(params[:id])

    if review.student_id == current_student.id
      review.destroy
      render json: { message: "Review deleted successfully" }
    else
      render json: { error: "You can only delete your own review" }, status: :forbidden
    end
  end
end