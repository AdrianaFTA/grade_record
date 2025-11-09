class GradesController < ApplicationController
  before_action :set_grade, only: %i[ show edit update destroy ]

  # GET /grades (Admin sees all, Student only sees their own)
  def index
    @grades = policy_scope(Grade) # Pundit handles the filtering based on the GradePolicy::Scope
  end

  # GET /grades/1
  def show
    authorize @grade # Checks GradePolicy#show?
  end

  def new
    @grade = Grade.new
    authorize @grade
  end

  def create
    @grade = Grade.new(grade_params)
    authorize @grade # Check if user can create (only admin can)

    if @grade.save
      redirect_to @grade, notice: "Grade was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # GET /grades/1/edit
  def edit
    authorize @grade # Check if user can edit (only admin can)
  end

  # PATCH/PUT /grades/1
  def update
    authorize @grade # Check if user can update
    if @grade.update(grade_params)
      redirect_to @grade, notice: "Grade was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /grades/1
  def destroy
    authorize @grade # Check if user can destroy (only admin can)
    @grade.destroy!
    redirect_to grades_url, notice: "Grade was successfully destroyed.", status: :see_other
  end

  private

  def set_grade
    @grade = Grade.find(params[:id])
  end

  def grade_params
    # Ensure you permit the fields
    params.require(:grade).permit(:user_id, :course_id, :score)
  end
end