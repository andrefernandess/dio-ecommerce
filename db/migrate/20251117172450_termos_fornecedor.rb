class TermosFornecedor < ActiveRecord::Migration[8.1]
  def change
    add_column :fornecedores, :termos, :string, limit: 5
  end
end
