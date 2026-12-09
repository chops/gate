defmodule GateRunTest do
  use Gate.DataCase

  test "The fetched prompt matches and both outcome fields are nil" do
    prompt = "After a reboot, scrolling and clicking between panes stopped working in tmux. `tmux show -g mouse` reports `off`. How do I fix both without restarting tmux?"
    {:ok, run} = Ash.create(Gate.Runs.Run, %{prompt: prompt}, action: :create)
    {:ok, saved} = Ash.get(Gate.Runs.Run, run.id)
    assert {saved.prompt, saved.reply, saved.error} == {prompt, nil, nil}
  end
end
