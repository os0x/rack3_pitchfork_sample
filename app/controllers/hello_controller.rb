class HelloController < ApplicationController
  skip_forgery_protection

  def index
    puts "params: #{params.inspect}"
    puts "raw_post:", request.raw_post
    puts 'request.env["rack.input"]:', request.env["rack.input"].read
    render json: { message: "Hello, Pitchfork!" }
  end
end
