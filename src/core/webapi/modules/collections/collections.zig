// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU Affero General Public License as
// published by the Free Software Foundation, either version 3 of the
// License, or (at your option) any later version.
//
// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
// GNU Affero General Public License for more details.
//
// You should have received a copy of the GNU Affero General Public License
// along with this program.  If not, see <https://www.gnu.org/licenses/>.

pub const NodeLive = @import("node_live.zig").NodeLive;
pub const ChildNodes = @import("ChildNodes.zig");
pub const DOMTokenList = @import("DOMTokenList.zig");
pub const RadioNodeList = @import("RadioNodeList.zig");
pub const HTMLCollection = @import("HTMLCollection.zig");
pub const HTMLAllCollection = @import("HTMLAllCollection.zig");
pub const HTMLOptionsCollection = @import("HTMLOptionsCollection.zig");
pub const HTMLFormControlsCollection = @import("HTMLFormControlsCollection.zig");

pub fn registerTypes() []const type {
    return &.{
        HTMLCollection,
        HTMLCollection.Iterator,
        @import("NodeList.zig"),
        @import("NodeList.zig").KeyIterator,
        @import("NodeList.zig").ValueIterator,
        @import("NodeList.zig").EntryIterator,
        @import("HTMLAllCollection.zig"),
        @import("HTMLAllCollection.zig").Iterator,
        HTMLOptionsCollection,
        HTMLFormControlsCollection,
        RadioNodeList,
        DOMTokenList,
        DOMTokenList.KeyIterator,
        DOMTokenList.ValueIterator,
        DOMTokenList.EntryIterator,
    };
}
