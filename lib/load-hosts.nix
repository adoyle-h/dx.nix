import-tree: hostDir:
import-tree
  .map import
  .pipeTo (builtins.foldl' (acc: item: acc // item) {})
hostDir
