-module(worker).
-behaviour(gen_server).

-export([start_link/0]).
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

start_link() ->
    gen_server:start_link(?MODULE, [], []).

init([]) ->
    io:format("Worker started~n"),
    {ok, #{counter => 0}}.

handle_call(get_counter, _From, State) ->
    Counter = maps:get(counter, State),
    {reply, Counter, State};
handle_call(_Request, _From, State) ->
    {reply, ok, State}.

handle_cast({increment_counter, Value}, State) ->
    Counter = maps:get(counter, State),
    NewState = State#{counter => Counter + Value},
    {noreply, NewState};
handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    io:format("Worker terminating~n"),
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.