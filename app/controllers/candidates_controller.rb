class CandidatesController < ApplicationController
  skip_before_action :authenticate_user!, only: [:index]
  before_action only: [:create] do
    unless can_create?
      render json: { error: "User not allowed to create a new candidate." }, status: :forbidden
    end
  end

  # results page is technically out of scope for this exercise/role, but it ended up being a small change
  def index
    @candidates = Candidate.all.sort_by { |c| -c.votes_count } # wireframe shows unsorted, but adding this for usability
    @message = "Results"
  end

  def create
    existing_candidate = Candidate.find_by(name: candidate_params[:name]) # checking for name exactly as entered but could normalize case/whitespace
    @candidate = existing_candidate ? existing_candidate : Candidate.new(candidate_params)

    # maintain atomicity: if either candidate creation or auto-vote fail, rollback both
    result = ActiveRecord::Base.transaction do
      if @candidate.save
        @vote = Vote.new(
          candidate_id: @candidate.id,
          user_id: current_user.id
        )
        raise ActiveRecord::Rollback unless @vote.save
      end
      true
    end

    if result
      render json: { message: "Your write-in candidate #{@candidate.name} was successfully created and your vote recorded.", redirect_link: results_candidates_path }, status: :created
    else
      render json: { error: "Error creating candidate: " + @candidate.errors.full_messages.to_sentence, redirect_link: votes_path }, status: :bad_request
    end
  end

  private

  # prevent users who have already voted or written in from creating new candidates (write-ins automatically cast a vote)
  def can_create?
    !current_user.has_voted? && !Candidate.max_limit_reached?
  end

  def candidate_params
    params.require(:candidate).permit(:name)
  end
end
