require 'rails_helper'

RSpec.describe Estudiante, type: :model do
  it { should validate_presence_of(:nombres) }
  it { should validate_presence_of(:apellidos) }
  it { should validate_presence_of(:carrera) }
  it { should validate_presence_of(:carnet) }

  it { should validate_length_of(:nombres).is_at_most(50) }
  it { should validate_length_of(:apellidos).is_at_most(50) }
  it { should validate_length_of(:carrera).is_at_most(80) }

  it { should validate_uniqueness_of(:carnet).case_insensitive }
  it { should allow_value("INF00123").for(:carnet) }
  it { should_not allow_value("", "###", "demasiado-largo-1234567").for(:carnet) }
end
