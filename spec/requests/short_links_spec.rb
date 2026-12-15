require 'rails_helper'

RSpec.describe 'Short links', type: :request do
  it 'sends /defra to the Defra talk slides with a temporary redirect' do
    get '/defra'

    expect(response).to have_http_status(:found)
    expect(response).to redirect_to('https://claude.ai/artifact/Evkij3MeiH58MVM9HN4rQb')
  end
end
