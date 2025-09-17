require 'rails_helper'

RSpec.describe "Contacts", type: :request do
  describe "GET /index" do
    it "returns http success" do
      get "/contacts/index"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /preview" do
    it "returns http success" do
      get "/contacts/preview"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /send_email" do
    it "returns http success" do
      get "/contacts/send_email"
      expect(response).to have_http_status(:success)
    end
  end

end
