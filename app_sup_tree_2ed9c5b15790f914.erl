%% Supervision tree for an OTP application
%% This module represents the complete supervision tree structure

-module(app_sup_tree_2ed9c5b15790f914).
-behaviour(application).

%% API
-export([start/2, stop/1]).

start(_StartType, _StartArgs) ->
    app_sup_tree_2ed9c5b15790f914_sup:start_link().

stop(_State) ->
    ok.