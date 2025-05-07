Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      # User routes
      resources :users, only: [:create] # POST /api/v1/users

      # Post routes
      resources :posts, only: [:index, :create, :update, :destroy]
      # GET    /api/v1/posts
      # POST   /api/v1/posts
      # GET    /api/v1/posts/:id (implicitly created by resources, but we'll use index for all)
      # PUT    /api/v1/posts/:id
      # DELETE /api/v1/posts/:id
    end
  end
end