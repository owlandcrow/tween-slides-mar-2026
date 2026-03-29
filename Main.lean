import TweenPres

open VersoSlides

def main (args : List String) : IO UInt32 :=
  slidesMain (doc := %doc TweenPres) (args := args)
