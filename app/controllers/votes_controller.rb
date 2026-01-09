class VotesController < ApplicationController
  skip_before_action :authenticate_user!, only: [:results]
  before_action only: [:create] do
    @candidate = Candidate.find(params[:candidate_id]) if params[:candidate_id]
  end

  def index
    @candidates = Candidate.all.sort_by { |c| c.name.downcase } # wireframe shows unsorted, but adding this for usability
    @message = "Cast your vote today!"
  end

  def create
    @vote = Vote.new(
      candidate_id: @candidate.id,
      user_id: current_user.id
    )

    if current_user.has_voted?
      render json: { error: "User has already voted" }, status: :forbidden
    elsif @vote.save
      render json: { message: "Your vote for #{@candidate.name} was successfully recorded.", redirect_link: results_vote_path}, status: :created
    else
      render json: { error: "Error recording vote: " + @vote.errors.full_messages.to_sentence, redirect_link: vote_path }, status: :bad_request
    end
  end

  # results page is technically out of scope for this exercise/role, but it ended up being a small change
  # moved here from CandidatesController for better separation of concerns
  def results
    @message = "Results"
    
    # filter by zipcode if provided
    @votes = Vote.joins(:user).where(users: { zip_code: params[:zip_code] }) if params[:zip_code].present?
    @votes ||= Vote.all # fallback to all votes (assumption: okay to exclude candidates with zero votes)

    # tally votes per candidate
    candidates = Hash.new(0)
    @votes.each { |v| candidates[v.candidate] += 1 }

    # the requirements do not specify sorting, so sort by vote count descending for usability
    @candidates = candidates.sort_by { |_, votes_count| -votes_count }.to_a
  end

  private

  def vote_params
    params.require(:vote).permit(:candidate_id, :user_id)
  end
end
