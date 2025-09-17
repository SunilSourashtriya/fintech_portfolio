require 'rails_helper'

RSpec.describe "EmailTemplates", type: :request do
  describe "GET /index" do
    it "returns http success" do
      get "/email_templates/index"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /new" do
    it "returns http success" do
      get "/email_templates/new"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /create" do
    it "returns http success" do
      get "/email_templates/create"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /edit" do
    it "returns http success" do
      get "/email_templates/edit"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /update" do
    it "returns http success" do
      get "/email_templates/update"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /destroy" do
    it "returns http success" do
      get "/email_templates/destroy"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /preview" do
    it "returns http success" do
      get "/email_templates/preview"
      expect(response).to have_http_status(:success)
    end
  end

end
