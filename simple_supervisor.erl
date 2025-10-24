-module(simple_supervisor).
-behaviour(supervisor).

%% API
-export([start_link/1]).
-export([init/1]).

start_link(Args) ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, Args).

init(_Args) ->
    Worker = #{id => simple_worker,
               start => {simple_worker, start_link, [[]]},
               restart => permanent,
               shutdown => 5000,
               type => worker,
               modules => [simple_worker]},
    
    Children = [Worker],
    RestartStrategy = {one_for_one, 5, 10},
    
    {ok, {RestartStrategy, Children}}.