%% OTP Supervision Tree Example
%% This module demonstrates a complete OTP application supervision tree.
%% The structure is as follows:
%% 
%% Application (simple_app)
%% └── Supervisor (simple_app_sup)
%%     └── Worker Process (simple_worker)

-module(otp_supervision_tree_12345).
-export([start/0, stop/0, print_tree/0]).

%% Start the application
start() ->
    case application:start(simple_app) of
        ok ->
            io:format("Application started successfully.~n");
        {error, {already_started, _}} ->
            io:format("Application is already running.~n");
        Error ->
            io:format("Failed to start application: ~p~n", [Error])
    end.

%% Stop the application
stop() ->
    case application:stop(simple_app) of
        ok ->
            io:format("Application stopped successfully.~n");
        Error ->
            io:format("Failed to stop application: ~p~n", [Error])
    end.

%% Print the supervision tree
print_tree() ->
    io:format("Supervision Tree Structure:~n"),
    io:format("===========================~n"),
    io:format("Application: simple_app~n"),
    io:format("├── Supervisor: simple_app_sup (one_for_one strategy)~n"),
    io:format("│   └── Child: simple_worker (gen_server)~n"),
    io:format("~n"),
    io:format("Strategy Details:~n"),
    io:format("- Restart Strategy: one_for_one~n"),
    io:format("- Max Restart: 5~n"),
    io:format("- Time Period: 10 seconds~n"),
    io:format("~n"),
    io:format("Child Specification:~n"),
    io:format("- ID: simple_worker~n"),
    io:format("- Start Func: {simple_worker, start_link, []}~n"),
    io:format("- Restart: permanent~n"),
    io:format("- Shutdown: 5000ms~n"),
    io:format("- Type: worker~n"),
    io:format("- Modules: [simple_worker]~n").