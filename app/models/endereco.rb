class Endereco < ApplicationRecord
    has_many :fornecedores_enderecos, dependent: :destroy
    has_many :fornecedores, through: :fornecedores_enderecos

    validates_presence_of :logradouro, :cidade, :estado, :cep
    validates_format_of :cep, with: /\A\d{5}-?\d{3}\z/
end
