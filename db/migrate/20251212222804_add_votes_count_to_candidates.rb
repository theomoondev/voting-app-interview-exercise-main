class AddVotesCountToCandidates < ActiveRecord::Migration[7.0]
  def change
    add_column :candidates, :votes_count, :integer, default: 0, null: false
    add_index :candidates, :votes_count
  end
end
