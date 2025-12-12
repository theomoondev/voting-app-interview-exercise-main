class VotesController < ApplicationController
    def index
        # shows all candidates that user can vote on
        # ability to write-in candidate (maybe separate form in react view)
    end

    def create
        # prevent users from voting more than once
    end
    
    private

    def vote_params
        params.require(:vote).permit(:candidate_id, :user_id)
    end
end
