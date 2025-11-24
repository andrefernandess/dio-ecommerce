class Carro < ApplicationRecord
  validates_presence_of :marca, :modelo, :ano
  validates_length_of :modelo, minimum: 3, maximum: 50
  validates_numericality_of :ano, only_integer: true, greater_than: 1900, less_than_or_equal_to: Date.current.year
end
