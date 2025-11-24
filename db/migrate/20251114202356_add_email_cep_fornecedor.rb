class AddEmailCepFornecedor < ActiveRecord::Migration[8.1]
  def change
    add_column :fornecedores, :email, :string, limit: 50
    add_column :fornecedores, :cep, :string, limit: 11
  end
end
