class TasksController < ApplicationController
  def index
    render json: Task.all
  end

  def show
    task = Task.find_by(id: params[:id])
    return render json: { error: "Not found" }, status: 404 unless task
    render json: task
  end

  def create
    task = Task.new(task_params)
    if task.save
      render json: task, status: :created
    else
      render json: task.errors, status: :unprocessable_entity
    end
  end

  def update
    task = Task.find_by(id: params[:id])
    return render json: { error: "Not found" }, status: 404 unless task
    task.update(task_params)
    render json: task
  end

  def destroy
    task = Task.find_by(id: params[:id])
    return render json: { error: "Not found" }, status: 404 unless task
    task.destroy
    render json: { deleted: true }
  end

private

  def task_params
    params.require(:task).permit(:title, :description, :completed)
  end
end
