local ok, plugins = pcall(require, "nix-plugins")
if ok then
    require("gloview")
    for _, path in ipairs(plugins) do
        hl.plugin.load(path)
    end
end
