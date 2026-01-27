class RequestsController < ApplicationController
  def index
    @requests = Request.all
  end

  def show
    @request = Request.find(params[:id])
  end

  def update
    @request = Request.find(params[:id])
    @request.update!(request_params)

    respond_to do |format|
      format.turbo_stream do
        render turbo_stream: [
          turbo_stream.replace("review_panel", template: "requests/show"),
          turbo_stream.replace("request_#{@request.id}",
                                partial: "requests/request",
                                locals: {request: @request})
        ]
      end
    end
  end

  private

  def request_params
    params.require(:request).permit(:status)
  end
end
