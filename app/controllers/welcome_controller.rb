class WelcomeController < ApplicationController
  def index
    render html: "Hi"
  end
end