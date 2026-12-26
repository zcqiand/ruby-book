    # tag: samples
    get    '/samples',     to: 'samples#list_samples'
    post   '/samples',     to: 'samples#create_sample'
    get    '/samples/:id', to: 'samples#get_sample'
    put    '/samples/:id', to: 'samples#update_sample'
    delete '/samples/:id', to: 'samples#delete_sample'
    put    '/samples/:id/ext', to: 'samples#update_sample_ext'

    # ...（summary、technical-requirements 两段从略）...

    # tag: test-records
    get    '/test-records',     to: 'test_records#list_test_records'
    post   '/test-records',     to: 'test_records#create_test_record'
    get    '/test-records/:id', to: 'test_records#get_test_record'
    put    '/test-records/:id', to: 'test_records#update_test_record'
    delete '/test-records/:id', to: 'test_records#delete_test_record'
    patch  '/test-records/:id/verdict', to: 'test_records#set_verdict'