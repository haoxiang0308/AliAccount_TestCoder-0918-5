-module(app_sup_tree_2ed9c5b15790f914_sup).
-behaviour(supervisor).

%% API
-export([start_link/0]).
-export([init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init(_Args) ->
    %% Define a worker child specification
    Worker = #{id => simple_worker,
               start => {simple_worker, start_link, [[]]},
               restart => permanent,
               shutdown => 5000,
               type => worker,
               modules => [simple_worker]},
    
    %% List of child processes
    Children = [Worker],
    
    %% Supervisor restart strategy
    RestartStrategy = {one_for_one, 5, 10},
    
    %% Return the supervisor specification
    {ok, {RestartStrategy, Children}}.