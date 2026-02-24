class TasksController < ApplicationController
  def index
    @tasks = Task.all
  end

  def create
    @task = Task.new
    @task["description"] = params["description"]
    @task["user_id"] = session["user_id"]
    @task.save
    redirect_to "/tasks"
  end

  def destroy
    @task = Task.find_by({ "id" => params["id"] })
    @task.destroy
    redirect_to "/tasks"
  end
end


# As an anonymous user, I cannot create new tasks.
# As a signed-in user, I want to create new tasks.
# As a signed-in user, I want to see my tasks.
# As a signed-in user, I want to be able to complete my tasks.