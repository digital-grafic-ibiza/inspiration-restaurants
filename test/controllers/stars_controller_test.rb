require 'test_helper'

class StarsControllerTest < ActionDispatch::IntegrationTest
  test "should get update" do
    get stars_update_url
    assert_response :success
  end

end
