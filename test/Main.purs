module Test.Main where

import Prelude

import Effect (Effect)
import Effect.Class.Console as Console
import Test.Assert (assertEqual)

main :: Effect Unit
main = do
  Console.log "log"
  Console.logShow 42
  Console.warn "warn"
  Console.warnShow true
  Console.error "error"
  Console.errorShow "err"
  Console.info "info"
  Console.infoShow 3.14
  Console.debug "debug"
  Console.debugShow [ 1, 2, 3 ]
  Console.time "t1"
  Console.timeLog "t1"
  Console.timeEnd "t1"
  Console.group "group"
  Console.log "log in group"
  Console.groupCollapsed "groupCollapsed"
  Console.log "log in groupCollapsed"
  Console.groupEnd
  Console.groupEnd
  res <- Console.grouped "grouped" do
    Console.log "log in grouped"
    pure 123
  assertEqual { actual: res, expected: 123 }
