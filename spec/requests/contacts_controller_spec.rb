# spec/requests/contacts_controller_spec.rb
require 'rails_helper'

RSpec.describe ContactsController, type: :request do
  let!(:organization) { Organization.create!(name: 'Acme Corp', email: 'test@yopmail.com') }
  let!(:contact) { Contact.create!(name: "Sunil", email: "sunil@example.com", organization: organization) }
  let!(:template) { EmailTemplate.create!(subject: "Welcome", body: "Hello {{name}}") }

  describe "GET /contacts" do
    it "renders index with contacts and email templates" do
      get contacts_path
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Contacts")
      expect(response.body).to include(contact.name)
      expect(response.body).to include(template.subject)
    end
  end

  describe "POST /contacts/preview" do
    context "with valid ids" do
      it "renders the preview as plain text" do
        debugger
        post preview_contacts_path, params: { contact_id: contact.id, template_id: template.id }
        expect(response).to have_http_status(:ok)
      end
    end

    context "with invalid ids" do
      it "returns not_found" do
        post preview_contacts_path, params: { contact_id: 9999, template_id: template.id }
        expect(response).to have_http_status(:not_found)
        expect(response.body).to include("not found")
      end
    end
  end

  describe "POST /contacts/send_email" do
    context "with valid ids" do
      it "redirects with flash notice (HTML)" do
        post send_email_contacts_path, params: { contact_id: contact.id, template_id: template.id }
        expect(response).to redirect_to(contacts_path)
        follow_redirect!
      end

      it "returns JSON success" do
        post send_email_contacts_path,
             params: { contact_id: contact.id, template_id: template.id },
             as: :json
        expect(response).to have_http_status(:ok)
        json = JSON.parse(response.body)
        expect(json["ok"]).to eq(true)
        expect(json["message"]).to include(contact.email)
      end
    end

    context "with invalid ids" do
      it "redirects with flash alert (HTML)" do
        post send_email_contacts_path, params: { contact_id: 9999, template_id: template.id }
        expect(response).to redirect_to(contacts_path)
        follow_redirect!
      end

      it "returns JSON error" do
        post send_email_contacts_path,
             params: { contact_id: 9999, template_id: template.id },
             as: :json
        expect(response).to have_http_status(:not_found)
        json = JSON.parse(response.body)
        expect(json["ok"]).to eq(false)
        expect(json["message"]).to eq("Contact or Template not found")
      end
    end
  end
end
