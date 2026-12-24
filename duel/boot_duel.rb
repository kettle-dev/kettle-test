# frozen_string_literal: true

# Loading the library, which every process that uses it pays once.
duel_process "boot: require kettle/test", code: %(require "kettle/test")
