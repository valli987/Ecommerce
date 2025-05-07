require "application_system_test_case"

class StoresTest < ApplicationSystemTestCase
  setup do
    @store = stores(:one)
  end

  test "visiting the index" do
    visit stores_url
    assert_selector "h1", text: "Stores"
  end

  test "should create store" do
    visit stores_url
    click_on "New store"

    fill_in "Bike model", with: @store.Bike_Model
    fill_in "Color", with: @store.Color
    fill_in "Sparepart name", with: @store.Sparepart_Name
    fill_in "Year of manufacture", with: @store.Year_of_Manufacture
    click_on "Create Store"

    assert_text "Store was successfully created"
    click_on "Back"
  end

  test "should update Store" do
    visit store_url(@store)
    click_on "Edit this store", match: :first

    fill_in "Bike model", with: @store.Bike_Model
    fill_in "Color", with: @store.Color
    fill_in "Sparepart name", with: @store.Sparepart_Name
    fill_in "Year of manufacture", with: @store.Year_of_Manufacture
    click_on "Update Store"

    assert_text "Store was successfully updated"
    click_on "Back"
  end

  test "should destroy Store" do
    visit store_url(@store)
    click_on "Destroy this store", match: :first

    assert_text "Store was successfully destroyed"
  end
end
