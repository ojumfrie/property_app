class PropertiesController < ApplicationController
  def index
    # render json: { message: "Properties endpoint working" }
    
    properties = Property.all

    # Filtering
    properties = properties.where("price >= ?", params[:min_price]) if params[:min_price]
    properties = properties.where("price <= ?", params[:max_price]) if params[:max_price]
    properties = properties.where(bedrooms: params[:bedrooms]) if params[:bedrooms]
    properties = properties.where(property_type: params[:property_type]) if params[:property_type]

    # Pagination
    properties = properties.page(params[:page]).per(20)

    render json: {
      data: properties,
      meta: {
        page: params[:page] || 1,
        total_pages: properties.total_pages
      }
    }
  end
end
