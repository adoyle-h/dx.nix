import-tree: hostDir:
import-tree
  .map (p: import p)
  .pipeTo (builtins.foldl' (acc: item: acc // item) {})
hostDir
