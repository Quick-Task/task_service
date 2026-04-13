module Tasks
  class GetTasks
    def self.call
      Task.all
    end
  end
end