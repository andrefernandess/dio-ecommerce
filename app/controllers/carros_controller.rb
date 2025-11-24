class CarrosController < ApplicationController
  require "byebug"
  def index
    @carros = Carro.all
  end

  def show
    @carro = Carro.find(params[:id])
  end

  def editar
    @carro = Carro.find(params[:id])
  end

  def novo
    @carro = Carro.new
  end

  def criar
    @carro = Carro.new(marca: params[:marca], modelo: params[:modelo], ano: params[:ano])
      if @carro.save
        flash[:notice] = "Carro criado com sucesso."
        redirect_to carros_index_path
      end

      render :novo, status: :unprocessable_entity
  end

  def alterar
    @carro = Carro.find(params[:id])
    @carro.marca =  params[:marca]
    @carro.modelo = params[:modelo]
    @carro.ano = params[:ano]

    if @carro.save
      flash[:notice] = "Carro alterado com sucesso."
      redirect_to carros_index_path and return
    end

    render :editar, status: :unprocessable_entity
  end

  def apagar
    carro = Carro.find(params[:id])
    carro.destroy

    flash[:notice] = "Carro apagado com sucesso."
    redirect_to carros_index_path
  end
end
