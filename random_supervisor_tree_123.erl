%% OTP Application Supervisor Tree Example
%% This file demonstrates a complete OTP application structure with supervisor and workers

-module(random_supervisor_tree_123).
-behaviour(supervisor).

%% API
-export([start_link/0, init/1]).

-define(SERVER, ?MODULE).

start_link() ->
    supervisor:start_link({local, ?SERVER}, ?MODULE, []).

%% Supervision tree specification
init([]) ->
    % Supervision strategy configuration
    SupFlags = #{strategy => one_for_one,
                 intensity => 4,
                 period => 3600},
    
    % Child specifications for worker processes
    ChildSpecs = [
        % First worker process
        #{id => worker_1,
          start => {simple_worker, start_link, []},
          restart => permanent,
          shutdown => 2000,
          type => worker,
          modules => [simple_worker]},
        
        % Second worker process
        #{id => worker_2,
          start => {simple_worker, start_link, []},
          restart => permanent,
          shutdown => 2000,
          type => worker,
          modules => [simple_worker]},
        
        % Additional worker if needed
        #{id => worker_3,
          start => {simple_worker, start_link, []},
          restart => permanent,
          shutdown => 2000,
          type => worker,
          modules => [simple_worker]}
    ],
    
    % Return the supervision tree specification
    {ok, {SupFlags, ChildSpecs}}.

%% Additional functions for managing the supervision tree can be added here
%% For example, functions to dynamically add/remove children, check status, etc.