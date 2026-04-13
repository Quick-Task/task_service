require 'grpc'
require_relative '../../../grpc/user_pb'
require_relative '../../../grpc/user_services_pb'

module Tasks
  class CreateTask
    def self.call(params)
      stub = UserService::Stub.new('localhost:50051', :this_channel_is_insecure)

      users = stub.get_users(Empty.new)

      user_exists = users.users.any? { |u| u.id == params[:user_id] }

      raise "Usuario no existe" unless user_exists

      Task.create!(
        title: params[:title],
        description: params[:description],
        user_id: params[:user_id],
        status: "pending"
      )
    end
  end
end