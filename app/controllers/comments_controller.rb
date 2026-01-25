class CommentsController < ApplicationController
  def create
    @request = Request.find(params[:request_id])
    @comment = @request.comments.create!(comment_params)

    respond_to do |format|
      format.turbo_stream
    end
  end

  private

  def comment_params
    params.require(:comment).permit(:body)
  end
end
