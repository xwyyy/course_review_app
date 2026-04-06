require "test_helper"

class Api::StudentsControllerTest < ActionDispatch::IntegrationTest
  test "should get sign_up" do
    get api_students_sign_up_url
    assert_response :success
  end

  test "should get login" do
    get api_students_login_url
    assert_response :success
  end

  test "should get logout" do
    get api_students_logout_url
    assert_response :success
  end
end
