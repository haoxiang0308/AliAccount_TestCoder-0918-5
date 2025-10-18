-module(my_supervisor).
-behaviour(supervisor).

%% API
-export([start_link/0]).

%% Supervisor callbacks
-export([init/1]).

-define(SERVER, ?MODULE).

start_link() ->
    supervisor:start_link({local, ?SERVER}, ?MODULE, []).

init([]) ->
    SupFlags = #{strategy => one_for_one,
                 intensity => 4,
                 period => 3600},
    
    ChildSpecs = [
        #{id => simple_worker_1,
          start => {simple_worker, start_link, []},
          restart => permanent,
          shutdown => 2000,
          type => worker,
          modules => [simple_worker]},
        #{id => simple_worker_2,
          start => {simple_worker, start_link, []},
          restart => permanent,
          shutdown => 2000,
          type => worker,
          modules => [simple_worker]}
    ],
    
    {ok, {SupFlags, ChildSpecs}}.