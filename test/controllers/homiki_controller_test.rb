require "test_helper"

class HomikiControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get homiki_index_url
    assert_response :success
  end

  test "should get lista" do
    get homiki_lista_url
    assert_response :success
  end

  test "should get dodaj" do
    get homiki_dodaj_url
    assert_response :success
  end
end
