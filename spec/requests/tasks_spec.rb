require 'rails_helper'

describe "Tasks", type: :request do
  let!(:tasks) { create_list(:task, 3) }

  describe "GET /index" do
    it "returns a list of tasks" do
      get '/tasks'

      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body).size).to eq(3)
    end
  end

  describe "POST /create" do
    let(:task_params) { { task: { name: "New Task" } } }

    it "creates a new task" do
      post '/tasks', params: task_params

      expect(response).to have_http_status(:created)
      expect(JSON.parse(response.body)["name"]).to eq("New Task")
    end
  end
end
