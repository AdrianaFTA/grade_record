# app/policies/grade_policy.rb
class GradePolicy < ApplicationPolicy
  # Applies to Grade model
  attr_reader :user, :grade

  def initialize(user, grade)
    @user = user
    @grade = grade
  end

  # Allow only admins to create grades
  def create?
    user.admin?
  end

  # Students can view only their own grades
  def show?
    user.admin? || grade.user_id == user.id
  end

  # Everyone logged in can see the index page
  def index?
    true
  end

  # Admins can edit or delete grades
  def update?
    user.admin?
  end

  def destroy?
    user.admin?
  end
end