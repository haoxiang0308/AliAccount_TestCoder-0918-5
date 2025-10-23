%% This module demonstrates the OTP supervision tree structure
-module(supervision_tree_kj78df).
-behaviour(application).

-export([start/2, stop/1]).

%% Application callbacks
start(_StartType, _StartArgs) ->
    otp_sup:start_link().

stop(_State) ->
    ok.

%% This represents the supervision tree structure:
%%
%%                    Application (supervision_tree_kj78df)
%%                           |
%%                    Supervisor (otp_sup)
%%                           |
%%                    Worker Process (worker)
%%
%% The supervisor uses a one_for_one restart strategy, meaning if the worker
%% process crashes, only that process will be restarted.