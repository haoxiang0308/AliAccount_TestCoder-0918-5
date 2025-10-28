-module(simple_app_sup).
-behaviour(supervisor).

-export([start_link/0]).
-export([init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    % 定义子进程规格
    ChildSpecs = [
        {simple_worker, 
         {simple_worker, start_link, []},
         permanent,
         5000,
         worker,
         [simple_worker]}
    ],
    % 返回监督策略
    {ok, {{one_for_one, 5, 60}, ChildSpecs}}.