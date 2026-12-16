#!/usr/bin/env lua

local lfs = require("lfs")

local categories = {
    [".jpg"] = "Images", [".png"] = "Images", [".webp"] = "Images",
    [".pdf"] = "Docs",   [".txt"] = "Docs",   [".md"]   = "Docs",
    [".doc"] = "Docs",   [".docx"] = "Docs",
    [".ppt"] = "Slides", [".pptx"] = "Slides",
    [".lua"] = "Code",   [".sh"]  = "Code",   [".py"]   = "Code",
    [".zip"] = "Archives", [".zst"] = "Archives", [".tar"] = "Archives"
}
local function ext_of(name)
    local ext = name:match("^.+(%..+)$")
    return ext and ext:lower() or ""
end

local function scan(dir)
    local entries = {}
    for entry in lfs.dir(dir) do
        if entry ~= "." and entry ~= ".." then
            local full = dir .. "/" .. entry
            local mode = lfs.attributes(full, "mode")
            local size = lfs.attributes(full, "size") or 0
            table.insert(entries, {
                name = entry,
                full = full,
                mode = mode,
                size = size
            })
        end
    end
    table.sort(entries, function(a, b)
        if a.mode ~= b.mode then
            return a.mode == "directory" -- folders first
        end
        return a.name:lower() < b.name:lower()
    end)
    return entries
end

local target = arg[1] or "."
local apply = (arg[2] == "--apply")

local items = scan(target)
for _, item in ipairs(items) do
    if item.mode == "directory" then
        print(string.format("[DIR]  %-30s", item.name .. "/"))
    elseif item.mode == "file" then
        local cat = categories[ext_of(item.name)] or "Other"
        print(string.format("[FILE] %-30s %8d B  -> %s/", item.name, item.size, cat))
        if apply then
            local dest_dir = target .. "/" .. cat
            lfs.mkdir(dest_dir)
            os.rename(item.full, dest_dir .. "/" .. item.name)
        end
    end
end

if not apply then
    print("\nPreview only. Run with --apply to move files.")
end