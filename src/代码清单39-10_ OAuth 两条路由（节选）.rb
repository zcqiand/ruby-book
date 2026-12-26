    # tag: oauth
    post '/oauth/authorize', to: 'oauth#authorize'
    post '/oauth/token',     to: 'oauth#token'