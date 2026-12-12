class MakePointsPhoneOptional < ActiveRecord::Migration[8.0]
  def change
    change_column_null :points, :phone, true
  end
end
