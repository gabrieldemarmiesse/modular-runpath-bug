"""Trigger the mojo compile / load."""
import hello
from hello import dispatch

print("dispatch.hello() ->", dispatch.hello())
