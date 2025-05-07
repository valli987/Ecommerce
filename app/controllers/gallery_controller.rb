class GalleryController < ApplicationController
  def index
    @bike_store = Store.all
  end

  def search
    word = '%' + params[:keyword] + '%'
    @search_results = Store.find_by_sql([
      "SELECT * FROM stores WHERE Bike_Model LIKE ? OR Year_of_Manufacture LIKE ? OR color LIKE ? OR price LIKE ?",
      word, word, word, word
    ])
  end

  def checkout
    amount_to_charge = session[:amount].to_i
    if request.post?
      ActiveMerchant::Billing::Base.mode = :test

      credit_card = ActiveMerchant::Billing::CreditCard.new(
        first_name: params[:first_name],
        last_name: params[:last_name],
        number: params[:credit_card_no].to_i,
        month: params[:check][:month].to_i,
        year: params[:check][:year].to_i,
        verification_value: params[:verification_number].to_i
      )

      gateway = ActiveMerchant::Billing::TrustCommerceGateway.new(
        login: 'TestMerchant',
        password: 'password',
        test: 'true'
      )

      response = gateway.authorize(amount_to_charge, credit_card)

      if response.success?
        gateway.capture(amount_to_charge, response.authorization)
        session[:cart_id] = nil
        session[:amount] = nil
        redirect_to action: :purchase_complete
      else
        flash[:notice] = "Something went wrong. Try again."
        render action: "checkout", status: :unprocessable_entity
      end
    end
  end

  def purchase_complete
  end
end
