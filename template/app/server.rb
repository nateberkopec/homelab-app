# frozen_string_literal: true

require "sinatra/base"

module App
  class Server < Sinatra::Base
    set :root, File.expand_path("..", __dir__)
    set :host_authorization, {permitted_hosts: []}

    get "/health" do
      status 204
    end

    get "/" do
      "Hello from __APP__"
    end
  end
end
