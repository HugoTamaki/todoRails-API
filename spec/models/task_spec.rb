require 'rails_helper'

describe Task, type: :model do
  describe 'validations' do
    it 'is valid with a name' do
      task = Task.new(name: 'Test Task')
      expect(task).to be_valid
    end

    it 'is invalid without a name' do
      task = Task.new(name: nil)
      expect(task).not_to be_valid
      expect(task.errors[:name]).to include("can't be blank")
    end
  end
end
