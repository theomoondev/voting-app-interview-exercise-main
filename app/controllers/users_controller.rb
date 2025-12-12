class UsersController < ApplicationController
    def login
        # login if email exists
        # signup and login if email doesn't exist
        # add user_id to session, maybe in app controller
    end

    # logging out does not appear to be in scope for this exercise, but adding this for testing purposes
    def logout
        # remove user_id from session
    end

    private

    def user_params
        params.require(:user).permit(:email, :zip_code)
    end
end
