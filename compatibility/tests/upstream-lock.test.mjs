import test from "node:test";
import assert from "node:assert/strict";
import {treeContentHash,verifyUpstreamLock} from "../upstream/lock.mjs";
const commit="fbf4756ee9a95eedf4ef55a3286b6f8b1c7d8731";
const tree="8c6e2999f447b521d76e501744df82741761393f";
const repository={commit,contentHash:"git-tree-sha1:"+tree};
test("canonical upstream tree lock preserves pinned revision",()=>{
  assert.equal(treeContentHash(tree),repository.contentHash);
  assert.equal(verifyUpstreamLock("webref",repository,{commit,tree,dirty:false}),repository.contentHash);
});
test("locked restore rejects wrong revision, tree, dirty checkout and legacy hash",()=>{
  const clean={commit,tree,dirty:false};
  assert.throws(()=>verifyUpstreamLock("webref",repository,{...clean,commit:"0".repeat(40)}),/Revision mismatch/);
  assert.throws(()=>verifyUpstreamLock("webref",repository,{...clean,tree:"0".repeat(40)}),/Git tree mismatch/);
  assert.throws(()=>verifyUpstreamLock("webref",repository,{...clean,dirty:true}),/Dirty upstream/);
  assert.throws(()=>verifyUpstreamLock("webref",{...repository,contentHash:"sha256:"+"0".repeat(64)},clean),/No canonical/);
});
