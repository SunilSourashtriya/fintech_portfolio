require 'rails_helper'

RSpec.describe EmailTemplatesController, type: :request do
 let!(:organization) { Organization.create!(name: 'Acme Corp', email: 'test@yopmail.com') }
  let!(:contact) { Contact.create!(name: "Sunil", email: "sunil@example.com", organization: organization) }
  let!(:template) { EmailTemplate.create!(subject: "Welcome", body: "Hello {{name}}") }

  describe "GET /email_templates" do
    it "lists templates" do
      get email_templates_path
      expect(response).to have_http_status(:ok)
    end
  end

  describe "GET /email_templates/new" do
    it "renders new form" do
      get new_email_template_path
      expect(response).to have_http_status(:ok)
    end
  end

  describe "POST /email_templates" do
    it "creates a template with valid params" do
      post email_templates_path, params: { email_template: { subject: "Hi", body: "Test" } }
      expect(response).to redirect_to(email_templates_path)
      follow_redirect!
      expect(flash[:notice]).to eq("Template created successfully.")
    end
  end

  describe "PATCH /email_templates/:id" do
    it "updates with valid params" do
      patch email_template_path(template), params: { email_template: { subject: "Updated" } }
      expect(response).to redirect_to(email_templates_path)
      follow_redirect!
      expect(flash[:notice]).to eq("Template updated successfully.")
      expect(template.reload.subject).to eq("Updated")
    end
  end

  describe "DELETE /email_templates/:id" do
    it "deletes template" do
      expect {
        delete email_template_path(template)
      }.to change(EmailTemplate, :count).by(-1)
      expect(response).to redirect_to(email_templates_path)
      follow_redirect!
      expect(flash[:notice]).to eq("Template deleted.")
    end
  end

  describe "GET /email_templates/:id/preview" do
    it "renders preview with contact" do
      get preview_email_template_path(template, contact_id: contact.id)
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Hello")
    end

    it "renders preview with first contact if no contact_id" do
      get preview_email_template_path(template)
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Hello")
    end

    it "returns not_found if no contacts exist" do
      Contact.delete_all
      get preview_email_template_path(template)
      expect(response).to have_http_status(:not_found)
      expect(response.body).to eq("No contact found for preview")
    end
  end

  describe "GET /email_templates/:id with invalid id" do
    it "redirects with alert" do
      get edit_email_template_path(id: 9999)
      expect(response).to redirect_to(email_templates_path)
      follow_redirect!
      expect(flash[:alert]).to eq("Template not found")
    end
  end
end
