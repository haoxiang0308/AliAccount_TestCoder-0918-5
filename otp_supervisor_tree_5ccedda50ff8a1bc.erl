%% OTP Application Supervisor Tree
%% This file contains a complete OTP application with supervisor and worker

-module(otp_supervisor_tree_5ccedda50ff8a1bc).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%% API
-export([start_worker/0, get_worker_status/0]).

%% Application callbacks
start(_StartType, _StartArgs) ->
    otp_sup_5ccedda50ff8a1bc:start_link().

stop(_State) ->
    ok.

%% API functions
start_worker() ->
    simple_worker:start_link().

get_worker_status() ->
    case whereis(simple_worker) of
        Pid when is_pid(Pid) ->
            {running, Pid};
        undefined ->
            {stopped, undefined}
    end.

%% ---------------------------------------------------
%% Supervisor module
%% ---------------------------------------------------
-module(otp_sup_5ccedda50ff8a1bc).
-behaviour(supervisor).

-export([start_link/0]).
-export([init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    Worker = {simple_worker, {simple_worker, start_link, []},
              permanent, 5000, worker, [simple_worker]},
    Procs = [Worker],
    {ok, {{one_for_one, 1, 5}, Procs}}.

%% ---------------------------------------------------
%% Worker module
%% ---------------------------------------------------
-module(simple_worker).
-behaviour(gen_server).

%% API
-export([start_link/0]).

%% gen_server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2,
         terminate/2, code_change/3]).

start_link() ->
    gen_server:start_link(?MODULE, [], []).

init([]) ->
    {ok, []}.

handle_call(_Request, _From, State) ->
    {reply, ignored, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.