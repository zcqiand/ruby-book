    # tag: auth
    post '/auth/login',  to: 'sessions#login'
    post '/auth/logout', to: 'sessions#logout'