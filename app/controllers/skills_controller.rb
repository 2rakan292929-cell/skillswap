class SkillsController < ApplicationController
  before_action :set_skill, only: %i[edit update destroy]

  def index
    @skills = Skill.includes(:user).order(created_at: :desc)
    @skills = @skills.where(category: params[:category]) if params[:category].present?
    @skills = @skills.where(skill_type: params[:skill_type]) if params[:skill_type].present?
  end

  def new
    @skill = Skill.new
  end

  def create
    user = User.first || User.create!(
      name: "Demo Student",
      email: "demo@skillswap.test",
      password: "password123"
    )
    @skill = user.skills.build(skill_params)

    if @skill.save
      redirect_to root_path, notice: "Skill was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @skill.update(skill_params)
      redirect_to root_path, notice: "Skill was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @skill.destroy
    redirect_to root_path, notice: "Skill was successfully deleted."
  end

  private

  def set_skill
    @skill = Skill.find(params[:id])
  end

  def skill_params
    params.require(:skill).permit(:title, :description, :category, :skill_type)
  end
end