class MakeEncryptedPasswordOptionalForUsers < ActiveRecord::Migration[8.1]
  def change
    change_column_null :users, :encrypted_password, true
    change_column_default :users, :encrypted_password, nil
  end
end
