class Api::V1::PostsController < ApplicationController
    before_action :set_post, only: [:update, :destroy]

      # GET /api/v1/posts
      def index
        # Order by created_at descending to show newest posts first
        # Include user information to avoid N+1 queries if you display user details with posts
        posts = Post.includes(:user).order(created_at: :desc)
        render json: { status: 'SUCCESS', message: 'Loaded posts', data: posts.map { |post| post_data(post) } }, status: :ok
      end

      # POST /api/v1/posts
      def create
        post = Post.new(post_params)
        # Ensure the user exists before creating a post for them
        unless User.exists?(post.user_id)
          render json: { status: 'ERROR', message: "User with ID #{post.user_id} not found" }, status: :not_found
          return
        end

        if post.save
          render json: { status: 'SUCCESS', message: 'Post created successfully', data: post_data(post) }, status: :created
        else
          render json: { status: 'ERROR', message: 'Post not created', errors: post.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # PUT /api/v1/posts/:id
      def update
        if @post.update(post_params)
          render json: { status: 'SUCCESS', message: 'Post updated successfully', data: post_data(@post) }, status: :ok
        else
          render json: { status: 'ERROR', message: 'Post not updated', errors: @post.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # DELETE /api/v1/posts/:id
      def destroy
        if @post.destroy
          render json: { status: 'SUCCESS', message: 'Post deleted successfully', data: post_data(@post) }, status: :ok
        else
          # This case is less likely if the record exists but good to have
          render json: { status: 'ERROR', message: 'Post not deleted', errors: @post.errors.full_messages }, status: :unprocessable_entity
        end
      end

      private

      def post_params
        params.require(:post).permit(:content, :user_id)
      end

      def set_post
        @post = Post.find_by(id: params[:id])
        unless @post
          render json: { status: 'ERROR', message: "Post with ID #{params[:id]} not found" }, status: :not_found
        end
      end

      def post_data(post)
        {
          id: post.id,
          content: post.content,
          user_id: post.user_id,
          # You might want to include some user details here as well
          user: {
            id: post.user.id,
            username: post.user.username
          },
          created_at: post.created_at,
          updated_at: post.updated_at
        }
      end
end

