class User < ApplicationRecord
  enum :role, {
    admin: 0,
    manager: 1,
    employee: 2
  }

  devise :database_authenticatable,
         :registerable,
         :jwt_authenticatable,
         jwt_revocation_strategy: Devise::JWT::RevocationStrategies::Null


  has_many :managed_projects,
           class_name: 'Project',
           foreign_key: :manager_id

  has_many :assigned_tasks,
           class_name: 'Task',
           foreign_key: :assignee_id
       
end