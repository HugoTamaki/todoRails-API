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

  describe "PUT /update" do
    let(:task) { tasks.first }
    let(:update_params) { { task: { name: "Updated Task" } } }

    it "updates an existing task" do
      put "/tasks/#{task.id}", params: update_params

      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)["name"]).to eq("Updated Task")
    end
  end

  describe "GET /show" do
    let(:task) { tasks.first }

    it "returns a specific task" do
      get "/tasks/#{task.id}"

      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)["id"]).to eq(task.id)
    end
  end

  describe "DELETE /destroy" do
    let(:task) { tasks.first }

    it "deletes a task" do
      delete "/tasks/#{task.id}"

      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)["message"]).to eq("Task deleted")
    end
  end
end
