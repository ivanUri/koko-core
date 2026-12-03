// Git tree object identities are independent of filesystem enumeration,
// locale, checkout timestamps and platform-specific file metadata.
export function treeContentHash(tree) {
  if (!/^[0-9a-f]{40}$/.test(tree)) throw new Error("Invalid Git tree SHA: "+tree);
  return "git-tree-sha1:"+tree;
}

export function verifyUpstreamLock(name, repository, observed) {
  if (!/^[0-9a-f]{40}$/.test(repository.commit??"") ||
      !/^git-tree-sha1:[0-9a-f]{40}$/.test(repository.contentHash??"")) {
    throw new Error("No canonical Git tree lock for "+name);
  }
  if (observed.commit!==repository.commit) throw new Error("Revision mismatch for "+name);
  const actual=treeContentHash(observed.tree);
  if (actual!==repository.contentHash) throw new Error("Git tree mismatch for "+name+": expected "+repository.contentHash+", got "+actual);
  if (observed.dirty) throw new Error("Dirty upstream checkout: "+name);
  return actual;
}
