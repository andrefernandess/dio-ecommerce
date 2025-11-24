class Fornecedor < ApplicationRecord
    belongs_to :fornecedor_tipo
    has_many :fornecedores_enderecos, dependent: :destroy
    has_many :enderecos, through: :fornecedores_enderecos

    validates_presence_of :nome, :cnpj, :fornecedor_tipo
    validates_format_of :cnpj, with: /\A\d{2}\.?\d{3}\.?\d{3}\/?\d{4}-?\d{2}\z/, message: "Formato invalido. Use 00.000.000/0000-00"
    validates_format_of :email, with: URI::MailTo::EMAIL_REGEXP
    validates_format_of :cep, with: /\A\d{5}-?\d{3}\z/

    validates_uniqueness_of :email, case_sensitive: false# ,scope: :cnpj -> valiador unico para email e cnpj juntos

    validates_acceptance_of :termos, accept: "1"

    # exemplo de validação customizada

    validate :validacao_customizada

    private
    def validacao_customizada
        if nome && nome.length < 3
            errors.add(:nome, "deve ter ao menos 3 caracteres")
        end
    end
end
