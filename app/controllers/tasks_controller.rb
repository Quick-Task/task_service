class TasksController < ApplicationController

  def create
    task = Tasks::CreateTask.call(task_params)
    render json: task
  end

  def index
    tasks = Tasks::GetTasks.call
    render json: tasks
  end

  private

  def task_params
    params.permit(:title, :description, :user_id)
  end
end