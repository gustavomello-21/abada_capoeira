class AddCountryToPoints < ActiveRecord::Migration[8.0]
  def change
    add_column :points, :country, :string, null: false, default: "Brasil"
  end
end
