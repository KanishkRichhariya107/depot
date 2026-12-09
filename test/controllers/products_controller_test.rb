require "test_helper"

class ProductsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @product = products(:ruby)
    @title = "The Great Book #{rand(1000)}"
    login_as users(:one)
  end

  test "should get index" do
    get products_url
    assert_response :success
  end

  test "should get new" do
    get new_product_url
    assert_response :success
  end

  test "should create product" do
    assert_difference("Product.count") do
      post products_url, params: { product: {
        title: "New Unique Book Title",
        description: "Five words or more in this description",
        price: 10.0,
        permalink: "new-unique-book",
        category_id: categories(:electronics).id,
        image: [ fixture_file_upload("lorem.jpg", "image/jpeg") ]
      } }
    end

    assert_redirected_to product_url(Product.last)
  end

  test "should show product" do
    get product_url(@product)
    assert_response :success
  end

  test "should get edit" do
    get edit_product_url(@product)
    assert_response :success
  end

  test "should update product" do
    patch product_url(@product), params: { product: { description: @product.description, price: @product.price, title: @title } }
    assert_redirected_to product_url(@product)
  end

  test "should destroy product" do
    assert_difference("Product.count", -1) do
      delete product_url(@product)
    end

    assert_redirected_to products_url
  end
  test "shoud get index" do
    get products_url
    assert_response :success
    assert_select "h1"
    assert_select "table"
    assert_select "a", minimum: 1
  end
  test "should not delete products referenced by line item" do
    product = products(:two)
    assert_raises ActiveRecord::RecordNotDestroyed do
      product.destroy!
    end
    assert Product.exists?(product.id)
  end
end
