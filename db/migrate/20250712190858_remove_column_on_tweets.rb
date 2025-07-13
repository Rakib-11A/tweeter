class RemoveColumnOnTweets < ActiveRecord::Migration[8.0]
  def change
    remove_column :tweets, :like
  end
end
