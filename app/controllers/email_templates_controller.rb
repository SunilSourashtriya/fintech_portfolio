class EmailTemplatesController < ApplicationController
  before_action :set_email_template, only: [:edit, :update, :destroy, :preview, :show]

  
  def index
    @email_templates = EmailTemplate.all
  end

  
  def show
  end

  
  def new
    @email_template = EmailTemplate.new
  end

  
  def create
    @email_template = EmailTemplate.new(email_template_params)
    if @email_template.save
      redirect_to email_templates_path, notice: "Template created successfully."
    else
      render :new
    end
  end

  # GET /email_templates/:id/edit
  def edit
  end

  
  def update
    if @email_template.update(email_template_params)
      redirect_to email_templates_path, notice: "Template updated successfully."
    else
      render :edit
    end
  end

  
  def destroy
    @email_template.destroy
    redirect_to email_templates_path, notice: "Template deleted."
  end


  def preview
    contact = Contact.find_by(id: params[:contact_id]) || Contact.first
    if contact
      render plain: @email_template.render_for(contact)
    else
      render plain: "No contact found for preview", status: :not_found
    end
  end

  private

  def set_email_template
    @email_template = EmailTemplate.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    redirect_to email_templates_path, alert: "Template not found"
  end

  def email_template_params
    params.require(:email_template).permit(:subject, :body)
  end
end
