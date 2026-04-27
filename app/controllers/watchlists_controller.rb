class WatchlistsController < ApplicationController
  before_action :authorize_request

  def index
    properties = current_user.saved_properties
                              .includes(:watchlists) # avoid N+1

    render json: properties
  end

  def create
    watchlist = current_user.watchlists.create(property_id: params[:property_id])

    if watchlist.persisted?
      render json: { message: 'Added to watchlist' }
    else
      render json: { error: watchlist.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    watchlist = current_user.watchlists.find_by(property_id: params[:property_id])
    
    if watchlist
      watchlist.destroy
      render json: { message: "Removed from watchlist" }
    else
      render json: { error: "Not found in watchlist" }, status: :not_found
    end
  end
end
