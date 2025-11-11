class GradesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_grade, only: [:show, :edit, :update, :destroy]
  after_action :verify_authorized, except: [:index]
  after_action :verify_policy_scoped, only: [:index]

  def index
    @grades = policy_scope(Grade)
    authorize Grade
  end

  def show
    authorize @grade
  end

  def new
    @grade = Grade.new
    authorize @grade
  end

  def create
    @grade = Grade.new(grade_params)
    authorize @grade

    if @grade.save
      redirect_to grades_path, notice: "Grade successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize @grade
  end

  def update
    authorize @grade
    if @grade.update(grade_params)
      redirect_to grades_path, notice: "Grade updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @grade
    @grade.destroy
    redirect_to grades_path, notice: "Grade deleted."
  end

  private

  def set_grade
    @grade = Grade.find(params[:id])
  end

  def grade_params
    # Only admins can assign a grade to another user
    if current_user.admin?
      params.require(:grade).permit(:user_id, :course, :score)
    else
      params.require(:grade).permit(:course, :score)
    end
  end
end