class TasksController < ApplicationController
  before_action :authenticate_user!

  def create

    project =
      Project.find(params[:project_id])

    unless project.manager == current_user
      return render json: {
        error: "Not Authorized"
      }, status: :forbidden
    end

    task =
      project.tasks.new(task_params)

    if task.save

      render json:
        task.as_json(
          include: [
            :project,
            :assignee
          ]
        ),
        status: :created

    else

      render json: {
        errors: task.errors.full_messages
      }, status: :unprocessable_entity
    end
  end

  private

  def task_params
    params.permit(
      :title,
      :status,
      :priority,
      :due_date,
      :assignee_id
    )
  end
end