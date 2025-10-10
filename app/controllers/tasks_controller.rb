class TasksController < ApplicationController
  before_action :set_task, only: %i[edit update destroy toggle]

  def index
    @tasks = Task.all.order(created_at: :desc)
    @completed_tasks = Task.where(completed: true)
    @pending_tasks = Task.where(completed: false)
    @task = Task.new # útil para o form na dashboard
  end

  def new
    @task = Task.new
  end

  def create
    @task = Task.new(task_params)
    if @task.save
      redirect_to tasks_path, notice: "Task criada com sucesso!"
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @task.update(task_params)
      redirect_to tasks_path, notice: "A Task foi atualizada com sucesso!"
    else
      render :edit
    end
  end

  def destroy
    @task.destroy
    redirect_to tasks_path, notice: "Task deletada com sucesso!"
  end

  # Toggle completada / pendente
  def toggle
    @task.update(completed: !@task.completed)
    redirect_to tasks_path
  end

  private

  def set_task
    @task = Task.find(params[:id])
  end

  def task_params
    params.require(:task).permit(:title, :description, :completed)
  end
end
