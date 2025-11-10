class GradesController < ApplicationController
  before_action :authenticate_user!

  def index
    @grades = current_user.grades
  end
end