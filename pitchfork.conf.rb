
timeout (ENV["PITCHFORK_TIMEOUT"] || 30).to_i

if ENV["LISTEN_UNIX"]
  listen ENV["LISTEN_UNIX"], backlog: 2048
else
  listen (ENV["PORT"] || 8080).to_i
end

worker_processes (ENV["WORKER_NUM"] || 8).to_i

after_mold_fork do |_server, _mold|
  # https://docs.ruby-lang.org/ja/3.4/method/Process/m/warmup.html
  Process.warmup
end
