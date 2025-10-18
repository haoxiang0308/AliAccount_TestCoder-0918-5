%% OTP Application Supervisor Tree Example
%% This file demonstrates a complete OTP application structure with:
%% - Application behavior
%% - Supervisor behavior
%% - Gen_server worker process

-module(otp_supervisor_tree).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%%====================================================================
%% Application callbacks
%%====================================================================

start(_StartType, _StartArgs) ->
    % Start the top-level supervisor
    otp_top_sup:start_link().

stop(_State) ->
    ok.

%%====================================================================
%% Internal modules for the supervision tree
%%====================================================================

% Top-level supervisor module
-module(otp_top_sup).
-behaviour(supervisor).

%% API
-export([start_link/0]).

%% Supervisor callbacks
-export([init/1]).

-define(SERVER, ?MODULE).

start_link() ->
    supervisor:start_link({local, ?SERVER}, ?MODULE, []).

init([]) ->
    % Define child specifications for the supervision tree
    SupFlags = #{strategy => one_for_one,
                 intensity => 5,
                 period => 60},
    
    % Child processes for the supervision tree
    ChildSpecs = [
        % Worker process example
        #{id => worker_1,
          start => {otp_worker, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [otp_worker]},
        
        % Another worker process
        #{id => worker_2,
          start => {otp_worker, start_link, [worker_2]},
          restart => temporary,
          shutdown => 5000,
          type => worker,
          modules => [otp_worker]}
    ],
    
    {ok, {SupFlags, ChildSpecs}}.

% Worker process module
-module(otp_worker).
-behaviour(gen_server).

%% API
-export([start_link/0, start_link/1]).

%% Gen Server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2,
         terminate/2, code_change/3]).

-record(state, {name = undefined}).

start_link() ->
    gen_server:start_link(?MODULE, [], []).

start_link(Name) ->
    gen_server:start_link(?MODULE, [Name], []).

init([]) ->
    init([?MODULE]);
init([Name]) ->
    State = #state{name = Name},
    {ok, State}.

handle_call(_Request, _From, State) ->
    {reply, ok, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.