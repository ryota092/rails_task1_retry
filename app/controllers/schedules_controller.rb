class SchedulesController < ApplicationController
# show/edit/update/destroyの前に対象レコードをセットする
before_action :set_schedule, only: [:show, :edit, :update, :destroy]

  def index
    @schedules = Schedule.all.order(start_date: :asc)
  end

  def new
    @schedule = Schedule.new
  end

  def create
    @schedule = Schedule.new(schedule_params)
    if @schedule.save
      flash[:notice] = "スケジュールを作成しました"
      redirect_to schedules_path
    else
      flash.now[:alert] = "スケジュールの作成に失敗しました"
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @schedule = Schedule.find(params[:id])
  end

  # before_actionでセットされた@scheduleを使用
  def edit
  end

  def update
    if @schedule.update(schedule_params)
      flash[:notice] = "予定を更新しました"
      redirect_to schedules_path
    else
      flash.now[:alert] = "更新に失敗しました"
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @schedule.destroy
    flash[:notice] = "スケジュールを削除しました"
    redirect_to schedules_path
  end

  private

  def set_schedule
    @schedule = Schedule.find(params[:id])
  end

  # Strong Parameters（許可されたカラムのみ受け取る）
  def schedule_params
    params.require(:schedule).permit(:title, :start_date, :end_date, :all_day, :memo)
  end


end
