class DoctorsController < ApplicationController
  before_action :set_doctor, only: %i[show edit update destroy]

  def index
    @doctors = Doctor.order(:last_name, :first_name)
  end

  def show; end

  def new
    @doctor = Doctor.new
  end

  def edit; end

  def create
    @doctor = Doctor.new(doctor_params)
    if @doctor.save
      redirect_to @doctor, notice: "Doctor created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @doctor.update(doctor_params)
      redirect_to @doctor, notice: "Doctor updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @doctor.destroy!
    redirect_to doctors_path, notice: "Doctor removed.", status: :see_other
  end

  private

  def set_doctor
    @doctor = Doctor.find(params[:id])
  end

  def doctor_params
    params.require(:doctor).permit(:first_name, :last_name, :specialty, :email, :phone)
  end
end
