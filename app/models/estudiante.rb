class Estudiante < ApplicationRecord
    validates :nombres,   presence: true, length: { maximum: 50 }
  validates :apellidos, presence: true, length: { maximum: 50 }
  validates :carrera,   presence: true, length: { maximum: 80 }
  validates :carnet,    presence: true,
                        uniqueness: { case_sensitive: false },
                        format: { with: /\A[a-zA-Z0-9\-]{3,15}\z/,
                                  message: "solo letras, números o guion (3-15)" }
end
