# app/policies/grade_policy.rb
class GradePolicy < ApplicationPolicy
  # The Scope determines WHICH records a user can see on the index page
  class Scope < Scope
    def resolve
      if user.admin?
        # Admin: see all grades
        scope.all
      else
        # Student: only see grades belonging to them
        scope.where(user: user)
      end
    end
  end

  # Check: Can the user view the list of grades? (Both can, but Scope limits student)
  def index?
    true
  end

  # Check: Can the user view a specific grade?
  def show?
    user.admin? || record.user == user
  end

  # Check: Can the user create/add a grade?
  def create?
    user.admin?
  end

  # Check: Can the user edit/update a grade?
  def update?
    user.admin?
  end

  # Check: Can the user delete a grade?
  def destroy?
    user.admin?
  end

  # New and Edit actions inherit from Create and Update
  def new?
    create?
  end

  def edit?
    update?
  end
end