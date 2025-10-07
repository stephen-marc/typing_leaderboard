class EnablePgcryptoExtension < ActiveRecord::Migration[8.0]
  def change
    enable_extension 'pgcrypto' # For gen_random_uuid()
    # If pgcrypto is not available or you prefer:
    # enable_extension 'uuid-ossp' # For uuid_generate_v4()
  end
end
