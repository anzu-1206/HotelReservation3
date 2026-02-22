# Be sure to restart your server when you modify this file.

# Version of your assets, change this if you want to expire all your assets.
Rails.application.config.assets.version = '1.0'

# Add additional assets to the asset load path.
# Rails.application.config.assets.paths << Emoji.images_path
# Add Yarn node_modules folder to the asset load path.
Rails.application.config.assets.paths << Rails.root.join('node_modules')

# Precompile additional assets.
# application.js, application.css, and all non-JS/CSS in the app/assets
# folder are already added.
# Rails.application.config.assets.precompile += %w( admin.js admin.css )

Rails.application.config.assets.precompile += %w( controllers/hello_controller.js )
Rails.application.config.assets.precompile += %w( controllers/index.js )
Rails.application.config.assets.precompile += %w[ application.css ]

Rails.application.config.assets.precompile += %w( footer.css )
Rails.application.config.assets.precompile += %w( search.css )

Rails.application.config.assets.precompile += %w( rooms_index.css )
Rails.application.config.assets.precompile += %w( rooms_new.css )
Rails.application.config.assets.precompile += %w( rooms_show.css )
Rails.application.config.assets.precompile += %w( rooms_search.css )
Rails.application.config.assets.precompile += %w( rooms_osaka.css )


Rails.application.config.assets.precompile += %w( users_index.css )
Rails.application.config.assets.precompile += %w( users_new.css )
Rails.application.config.assets.precompile += %w( user_account_setting.css )

Rails.application.config.assets.precompile += %w( reservations_index.css )
Rails.application.config.assets.precompile += %w( reservation_edit.css )
Rails.application.config.assets.precompile += %w( confirm.css )

Rails.application.config.assets.precompile += %w( script.js )
Rails.application.config.assets.precompile += %w( tab.js )
