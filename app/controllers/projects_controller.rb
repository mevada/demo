class ProjectsController < ApplicationController
  include Authorization

  before_action :authenticate_user!

  def index

    projects =
      if admin?
        Project.all

      elsif manager?
        Project.where(
          manager_id: current_user.id
        )

      else
        Project.joins(:tasks)
               .where(tasks: {
                 assignee_id: current_user.id
               })
               .distinct
      end

    projects =
      projects.includes(
        :manager,
        tasks: :assignee
      )

    projects =
      projects.page(params[:page])
              .per(10)

    render json: projects.as_json(
      include: {
        manager: {
          only: [:name, :email]
        },
        tasks: {
          include: {
            assignee: {
              only: [:name, :email]
            }
          }
        }
      }
    )
  end
end