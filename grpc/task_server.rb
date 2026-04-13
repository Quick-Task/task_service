
require File.expand_path('../config/environment', __dir__)
require_relative '../app/models/task'

require 'grpc'
require_relative 'task_services_pb'

class TaskServiceServer < TaskService::Service
  def get_tasks(_empty, _call)
    tasks = Task.all

    TaskList.new(
      tasks: tasks.map do |t|
        TaskMessage.new(
          id: t.id,
          title: t.title,
          description: t.description,
          status: t.status,
          user_id: t.user_id
        )
      end
    )
  end
end

def main
  server = GRPC::RpcServer.new
  server.add_http2_port('0.0.0.0:50052', :this_port_is_insecure)
  server.handle(TaskServiceServer)
  puts "Task gRPC server running on 50052..."
  server.run_till_terminated
end

main