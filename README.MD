File Organizer (Lua)

A small Lua script that sorts the files in a folder into category subfolders (Images, Docs, Slides, Code, Archives, Other) based on file extension. It previews by default and only moves files when you ask it to.

Requirements
Lua 5.1+ (or LuaJIT)
LuaFileSystem (lfs)
sh
luarocks install luafilesystem
Usage
sh
# Preview only (nothing is moved)
lua organizer.lua /path/to/folder

# Actually move the files
lua organizer.lua /path/to/folder --apply

If no path is given, the current directory (.) is used. Note that the path must come first, then --apply.

Example output
[DIR]  projects/
[FILE] notes.md                      1204 B  -> Docs/
[FILE] photo.jpg                   845321 B  -> Images/
[FILE] backup.zip                 5242880 B  -> Archives/

Preview only. Run with --apply to move files.
Categories
Category	Extensions
Images	.jpg .png .webp
Docs	.pdf .txt .md .doc .docx
Slides	.ppt .pptx
Code	.lua .sh .py
Archives	.zip .zst .tar
Other	anything not listed above

Add or change categories by editing the categories table at the top of the script.

Notes
Only files directly inside the target folder are processed; subfolders are listed but left untouched.
Extension matching is case-insensitive.
If a file with the same name already exists in the destination folder, it will be overwritten. Run the preview first and check for duplicates.