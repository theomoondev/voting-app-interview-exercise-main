class CandidatesController < ApplicationController
    def create
        # write-ins automatically cast a vote (rollback if one fails - atomic transation?)
        # prevent users who have already voted or written in from creating new candidates
    end

    private

    def candidate_params
        params.require(:candidate).permit(:name)
    end
end
