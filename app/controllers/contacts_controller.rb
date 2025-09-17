class ContactsController < ApplicationController
  # GET /contacts
  def index
    @contacts = Contact.includes(:organization, :portfolios).all
    @email_templates = EmailTemplate.all

    respond_to do |format|
      format.html
    end
  end

  # POST /contacts/preview
  def preview
    contact = Contact.find(params[:contact_id])
    template = EmailTemplate.find(params[:template_id])

    # Return rendered email as plain text
    render plain: template.render_for(contact)
  rescue ActiveRecord::RecordNotFound
    render plain: "Contact or Template not found", status: :not_found
  end

  # POST /contacts/send_email
  def send_email
    contact = Contact.find(params[:contact_id])
    template = EmailTemplate.find(params[:template_id])

    message = "Email sent to #{contact.email}"

    respond_to do |format|
      format.html do
        flash[:notice] = message
        redirect_to contacts_path
      end
      format.json { render json: { ok: true, message: message, contact_id: contact.id, template_id: template.id } }
    end
  rescue ActiveRecord::RecordNotFound
    error = "Contact or Template not found"
    respond_to do |format|
      format.html do
        flash[:alert] = error
        redirect_to contacts_path
      end
      format.json { render json: { ok: false, message: error }, status: :not_found }
    end
  end
end
