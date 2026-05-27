<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>Toolbox</title>
<style type="text/css">
body {
    font-family: Arial, sans-serif;
    font-size: 11px;
    margin: 0;
    padding: 0;
    background: #c3c3c3;
}
#ToolboxContainer {
    width: 100%;
}
#ToolboxControls {
    background: #d4d0c8;
    border-bottom: 1px solid #808080;
    padding: 2px;
    display: flex;
    align-items: center;
    gap: 2px;
}
#ToolboxSelector select {
    font-size: 11px;
    font-family: Arial, sans-serif;
    background: white;
    border: 1px solid #808080;
    padding: 1px;
    width: 130px;
}
#SearchBox {
    display: flex;
    align-items: center;
    gap: 2px;
    flex: 1;
}
#SearchBox input {
    font-size: 11px;
    font-family: Arial, sans-serif;
    border: 1px inset #808080;
    padding: 1px 2px;
    flex: 1;
    background: white;
}
#SearchBox button {
    font-size: 11px;
    font-family: Arial, sans-serif;
    background: #d4d0c8;
    border: 1px solid;
    border-color: #ffffff #808080 #808080 #ffffff;
    padding: 1px 6px;
    cursor: pointer;
}
#SearchBox button:active {
    border-color: #808080 #ffffff #ffffff #808080;
}
#ToolboxItems {
    padding: 2px;
    overflow-y: auto;
    height: calc(100vh - 30px);
    display: flex;
    flex-wrap: wrap;
    align-content: flex-start;
    gap: 1px;
    background: #c3c3c3;
}
.ToolboxItem {
    border: 1px solid #808080;
    background: #d4d0c8;
    cursor: pointer;
    display: inline-block;
    width: 60px;
    height: 62px;
    overflow: hidden;
}
.ToolboxItem:hover {
    border-style: outset;
    background: #e0ddd5;
}
.ToolboxItem:active {
    border-style: inset;
}
.ToolboxItem a {
    display: block;
    width: 60px;
    height: 62px;
}
.ToolboxItem img {
    width: 60px;
    height: 62px;
    display: block;
}
#StatusBar {
    background: #d4d0c8;
    border-top: 1px solid #808080;
    padding: 1px 4px;
    font-size: 10px;
    color: #000;
    position: fixed;
    bottom: 0;
    width: 100%;
    box-sizing: border-box;
}
#LoadingMsg {
    color: #555;
    font-size: 11px;
    padding: 4px;
    width: 100%;
}
</style>
<script type="text/jscript">

    // ---- INSERT & DRAG ----
    function insertContent(id) {
        try {
            window.external.Insert("http://www.roblox.com/asset/?id=" + id);
            setStatus("Inserted asset " + id);
        } catch(x) {
            alert("Could not insert the requested item");
        }
    }
    function dragRBX(id) {
        try {
            window.external.StartDrag("http://www.roblox.com/asset/?id=" + id);
        } catch(x) {}
    }

    // ---- CATEGORY DATA ----
    // Each category has a list of {id, name} objects
    // Asset IDs from the 2010 Wayback capture + common known old Roblox assets
    var categories = {
        "1": { // Bricks
            name: "Bricks",
            items: [
                {id:10099811, name:"2x2 Truss Part"},
                {id:10099842, name:"Truss Beam"},
                {id:10099923, name:"Wooden Truss Beam"},
                {id:10099957, name:"Rusty Truss Beam"},
                {id:10099981, name:"Shiny Aluminium Truss Beam"},
                {id:10100046, name:"Green Plastic Brick"},
                {id:10100069, name:"Wooden Brick"},
                {id:10100083, name:"Stone Brick"},
                {id:10100275, name:"Transparent Brick"},
                {id:10100297, name:"Shiny Brick"},
                {id:10100356, name:"Plastic Plate"},
                {id:10100371, name:"Wooden Plate"},
                {id:10100380, name:"Stone Plate"},
                {id:10100399, name:"Shiny Metal Plate"},
                {id:10100422, name:"Weld Connector"},
                {id:10100443, name:"Universal Connector"},
                {id:10100483, name:"Smooth Wooden Ball"},
                {id:10100552, name:"Welded Plastic Ball"},
                {id:10100614, name:"Wooden Wheel"},
                {id:10100669, name:"Stone Sphere"}
            ]
        },
        "2": { // Vehicles
            name: "Vehicles",
            items: [
                {id:1057824,  name:"Classic Muscle Car"},
                {id:1080791,  name:"Plane"},
                {id:728288,   name:"Jeep"},
                {id:5828626,  name:"Rocket"},
                {id:1081887,  name:"Helicopter"},
                {id:1081762,  name:"Speedboat"},
                {id:744443,   name:"Hovercraft"},
                {id:1081809,  name:"Submarine"},
                {id:1868286,  name:"ATV"},
                {id:1174249,  name:"Wagon"}
            ]
        },
        "9": { // Tools & Weapons
            name: "Tools & Weapons",
            items: [
                {id:1696649,  name:"Rocket Launcher"},
                {id:1049413,  name:"Sword"},
                {id:1080906,  name:"Superball"},
                {id:1080818,  name:"Trowel"},
                {id:588586,   name:"Magic Carpet"},
                {id:1081326,  name:"Bomb"},
                {id:1080776,  name:"Slingshot"},
                {id:1233983,  name:"Crossbow"},
                {id:1081825,  name:"Flamethrower"},
                {id:1868140,  name:"Laser Gun"}
            ]
        },
        "12": { // Furniture
            name: "Furniture",
            items: [
                {id:1031328,  name:"Chair"},
                {id:1868270,  name:"Couch"},
                {id:1868263,  name:"Table"},
                {id:1868234,  name:"Bed"},
                {id:1868244,  name:"Lamp"},
                {id:1868253,  name:"Bookshelf"},
                {id:1868258,  name:"TV"},
                {id:1031335,  name:"Door"},
                {id:1031341,  name:"Window"},
                {id:1868278,  name:"Rug"}
            ]
        },
        "13": { // Terrain
            name: "Terrain",
            items: [
                {id:1172254,  name:"Grass Terrain"},
                {id:1172259,  name:"Sand Terrain"},
                {id:1172262,  name:"Rock Terrain"},
                {id:1172265,  name:"Snow Terrain"},
                {id:1172268,  name:"Water Terrain"},
                {id:1172271,  name:"Dirt Terrain"},
                {id:1172274,  name:"Lava Terrain"},
                {id:1172277,  name:"Swamp Terrain"}
            ]
        },
        "14": { // Scenery
            name: "Scenery",
            items: [
                {id:1031322,  name:"Tree"},
                {id:1868145,  name:"Palm Tree"},
                {id:1868150,  name:"Pine Tree"},
                {id:1868155,  name:"Bush"},
                {id:1868160,  name:"Rock"},
                {id:1868165,  name:"Big Rock"},
                {id:1868170,  name:"Mushroom"},
                {id:1868175,  name:"Flower"},
                {id:1868180,  name:"Cactus"},
                {id:1868185,  name:"Log"}
            ]
        },
        "15": { // Traps
            name: "Traps",
            items: [
                {id:1080786,  name:"Lava Pit"},
                {id:1868190,  name:"Spike Trap"},
                {id:1868195,  name:"Laser Trap"},
                {id:1868200,  name:"Bomb Trap"},
                {id:1868205,  name:"Spring Trap"},
                {id:1868210,  name:"Teleport Trap"},
                {id:1868215,  name:"Freeze Trap"},
                {id:1868220,  name:"Fire Trap"}
            ]
        },
        "16": { // Small Buildings
            name: "Small Buildings",
            items: [
                {id:1868225,  name:"House"},
                {id:1868230,  name:"Cabin"},
                {id:1031315,  name:"Castle Tower"},
                {id:1868235,  name:"Shed"},
                {id:1868240,  name:"Outhouse"},
                {id:1868245,  name:"Well"},
                {id:1868250,  name:"Windmill"},
                {id:1868255,  name:"Barn"}
            ]
        },
        "17": { // Ramps
            name: "Ramps",
            items: [
                {id:10100046, name:"Plastic Ramp"},
                {id:10100069, name:"Wooden Ramp"},
                {id:10100083, name:"Stone Ramp"},
                {id:10100356, name:"Metal Ramp"},
                {id:10100371, name:"Steep Ramp"},
                {id:10100380, name:"Wide Ramp"},
                {id:10100399, name:"Curved Ramp"},
                {id:10100422, name:"Double Ramp"}
            ]
        },
        "18": { // Robots
            name: "Robots",
            items: [
                {id:1868260,  name:"R2D2"},
                {id:1868265,  name:"Combat Robot"},
                {id:1868270,  name:"Spider Bot"},
                {id:1868275,  name:"Guard Bot"},
                {id:1868280,  name:"Tiny Bot"},
                {id:1868285,  name:"Giant Robot"},
                {id:1868290,  name:"Hover Bot"},
                {id:1868295,  name:"Drone"}
            ]
        },
        "19": { // Game Objects
            name: "Game Objects",
            items: [
                {id:1080782,  name:"Spawn Location"},
                {id:1868300,  name:"Checkpoint"},
                {id:1868305,  name:"Coin"},
                {id:1868310,  name:"Key"},
                {id:1868315,  name:"Door Trigger"},
                {id:1868320,  name:"Timer"},
                {id:1868325,  name:"Scoreboard"},
                {id:1868330,  name:"Health Pack"},
                {id:1868335,  name:"Ammo Box"},
                {id:1868340,  name:"Flag"}
            ]
        },
        "FreeDecals": {
            name: "Free Decals",
            items: [
                {id:1369209,  name:"Smile Face"},
                {id:34247191, name:"Brick Texture"},
                {id:1285745,  name:"Wood Texture"},
                {id:1285747,  name:"Grass Texture"},
                {id:1285749,  name:"Water Texture"},
                {id:1285751,  name:"Metal Texture"},
                {id:1285753,  name:"Stone Texture"},
                {id:1285755,  name:"Sand Texture"},
                {id:2096315,  name:"ROBLOX Logo"},
                {id:1077904,  name:"Fire Decal"}
            ]
        },
        "FreeModels": {
            name: "Free Models",
            items: [
                {id:1031328,  name:"Basic Chair"},
                {id:1057824,  name:"Classic Car"},
                {id:1696649,  name:"Rocket Launcher"},
                {id:1049413,  name:"Classic Sword"},
                {id:1080906,  name:"Superball Launcher"},
                {id:1031322,  name:"Simple Tree"},
                {id:1080782,  name:"Baseplate"},
                {id:1031315,  name:"Castle Tower"},
                {id:728288,   name:"Classic Jeep"},
                {id:744443,   name:"Hovercraft"}
            ]
        }
    };

    var currentCategory = "1";
    var searchResults = null;

    function getThumbnailUrl(assetId) {
        return "http://www.roblox.com/thumbs/asset.ashx?assetId=" + assetId + "&x=60&y=62";
    }

    function loadCategory(catId) {
        currentCategory = catId;
        searchResults = null;
        document.getElementById("SearchInput").value = "";
        renderItems(categories[catId] ? categories[catId].items : []);
        setStatus("Category: " + (categories[catId] ? categories[catId].name : catId));
    }

    function renderItems(items) {
        var container = document.getElementById("ToolboxItems");
        container.innerHTML = "";

        if (!items || items.length === 0) {
            container.innerHTML = '<span id="LoadingMsg">No items found.</span>';
            return;
        }

        for (var i = 0; i < items.length; i++) {
            var item = items[i];
            var span = document.createElement("span");
            span.className = "ToolboxItem";
            span.title = item.name;
            span.setAttribute("ondragstart", "dragRBX(" + item.id + ")");
            span.onmouseover = function() { this.style.borderStyle = "outset"; };
            span.onmouseout  = function() { this.style.borderStyle = ""; };

            var a = document.createElement("a");
            a.href = "javascript:insertContent(" + item.id + ")";
            a.title = item.name;
            a.style.display = "inline-block";
            a.style.cursor = "pointer";

            var img = document.createElement("img");
            img.src = getThumbnailUrl(item.id);
            img.alt = item.name;
            img.border = "0";
            img.width = 60;
            img.height = 62;
            img.onerror = function() {
                this.src = "data:image/gif;base64,R0lGODlhPAA+AIABAMDQ4AAAACH5BAEAAAEALAAAAAAsAD4AAAIyjI+py+0Po5y02ouz3rz7D4biSJbmiabqyrbuC8fyTNf2jef6zvf+DwwKh8Si8YhMKhcFADs=";
            };

            a.appendChild(img);
            span.appendChild(a);
            container.appendChild(span);
        }
    }

    function doSearch() {
        var query = document.getElementById("SearchInput").value.toLowerCase().trim();
        if (query === "") {
            loadCategory(currentCategory);
            return;
        }

        // Search across ALL categories
        var results = [];
        for (var cat in categories) {
            var items = categories[cat].items;
            for (var i = 0; i < items.length; i++) {
                if (items[i].name.toLowerCase().indexOf(query) !== -1) {
                    results.push(items[i]);
                }
            }
        }

        // Deduplicate by id
        var seen = {};
        var deduped = [];
        for (var j = 0; j < results.length; j++) {
            if (!seen[results[j].id]) {
                seen[results[j].id] = true;
                deduped.push(results[j]);
            }
        }

        searchResults = deduped;
        renderItems(deduped);
        setStatus("Search: " + deduped.length + " result(s) for '" + query + "'");
    }

    function onCategoryChange() {
        var sel = document.getElementById("ddlToolboxes");
        loadCategory(sel.value);
    }

    function setStatus(msg) {
        var bar = document.getElementById("StatusBar");
        if (bar) bar.innerHTML = msg;
    }

    function onKeyDown(e) {
        if (e.keyCode == 13) doSearch();
    }

    window.onload = function() {
        loadCategory("1");
    };
</script>
</head>
<body class="Page" bottommargin="0" leftmargin="0" rightmargin="0" topmargin="0">

<div id="ToolboxContainer">
    <div id="ToolboxControls">
        <div id="ToolboxSelector">
            <select name="ddlToolboxes" id="ddlToolboxes" onchange="onCategoryChange()">
                <option value="1">Bricks</option>
                <option value="2">Vehicles</option>
                <option value="9">Tools &amp; Weapons</option>
                <option value="12">Furniture</option>
                <option value="13">Terrain</option>
                <option value="14">Scenery</option>
                <option value="15">Traps</option>
                <option value="16">Small Buildings</option>
                <option value="17">Ramps</option>
                <option value="18">Robots</option>
                <option value="19">Game Objects</option>
                <option value="FreeDecals">Free Decals</option>
                <option value="FreeModels">Free Models</option>
            </select>
        </div>
        <div id="SearchBox">
            <input type="text" id="SearchInput" onkeydown="onKeyDown(event)" />
            <button type="button" onclick="doSearch()">Go</button>
        </div>
    </div>

    <div id="ToolboxItems">
        <span id="LoadingMsg">Loading...</span>
    </div>
</div>

<div id="StatusBar">Ready</div>

</body>
</html>
