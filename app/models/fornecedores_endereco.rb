class FornecedoresEndereco < ApplicationRecord
  belongs_to :endereco
  belongs_to :fornecedor
end
