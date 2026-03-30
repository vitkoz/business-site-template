# frozen_string_literal: true

class HomeController < ApplicationController
  def index
    @site = SiteConfig.data
  end

  def contact
    permitted = params.permit(:name, :email, :message)
    if permitted[:name].present? && permitted[:email].present? && permitted[:message].present?
      redirect_to root_path(anchor: "contact"), notice: "Thanks — we’ll get back to you soon."
    else
      redirect_to root_path(anchor: "contact"), alert: "Please fill in all fields."
    end
  end
end
