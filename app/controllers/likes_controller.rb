class LikesController < ApplicationController
  before_action :set_tweet
  def create
    @tweet.increment!(:likes_count)
    # respond_to do |format|
    #   format.turbo_stream
    #   format.html { redirect_to tweets_path}
    # end
    redirect_to @tweet
  end

  private
  def set_tweet
    @tweet = Tweet.find(params[:tweet_id])
  end
end
