class Api::V1::UsersController < ApplicationController
     # POST /api/v1/users
     def create
        user = User.new(user_params)
        if user.save
          render json: { status: 'SUCCESS', message: 'User created successfully', data: user_data(user) }, status: :created
        else
          render json: { status: 'ERROR', message: 'User not created', errors: user.errors.full_messages }, status: :unprocessable_entity
        end
      end

      private

      def user_params
        params.require(:user).permit(:username, :email, :first_name, :last_name)
      end

      def user_data(user)
        {
          id: user.id,
          username: user.username,
          email: user.email,
          first_name: user.first_name,
          last_name: user.last_name,
          created_at: user.created_at
        }
      end
end