class RemoveColumnToTweets < ActiveRecord::Migration[8.0]
  def change
    remove_column :tweets, :likes_count
  end
end
