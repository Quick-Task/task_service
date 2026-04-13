require 'grpc'
require_relative '../../../grpc/user_pb'
require_relative '../../../grpc/user_services_pb'
require Rails.root.join('grpc/user_client')

module Tasks
  class CreateTask
    def self.call(params)
      client = UserClient.new
      users = client.get_users

      user_exists = users&.users&.any? { |u| u.id == params[:user_id] }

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