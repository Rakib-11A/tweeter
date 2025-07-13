class AddcolumntToTweets < ActiveRecord::Migration[8.0]
  def change
    add_column :tweets, :like, :integer
  end
end
