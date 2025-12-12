class VotesController < ApplicationController
  before_action only: [:create] do
    @candidate ||= Candidate.find(params[:candidate_id]) if params[:candidate_id]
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
      render json: { message: "Your vote for #{@candidate.name} was successfully recorded.", redirect_link: results_candidate_path}, status: :created
    else
      render json: { error: "Error recording vote: " + @vote.errors.full_messages.to_sentence, redirect_link: votes_path }, status: :bad_request
    end
  end

  private

  def vote_params
    params.require(:vote).permit(:candidate_id, :user_id)
  end
end
