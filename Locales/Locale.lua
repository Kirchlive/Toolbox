----------------------------------------------------------------------
-- Toolbox - Locale
-- Keys are the English text; a missing translation falls back to the key itself.
-- Locales/<locale>.lua fill Toolbox.locales[<locale>]. The language is chosen per lookup: ToolboxDB.locale (e.g.
-- "deDE"/"enUS") overrides GetLocale() for text built after ADDON_LOADED; labels built at file load (tables at the
-- top of a file) follow GetLocale() only, because SavedVariables load after the addon's files.
----------------------------------------------------------------------
Toolbox.locales = {}
Toolbox.L = setmetatable({}, { __index = function(_, key)
    local db = Toolbox.db
    local strings = Toolbox.locales[db and db.locale or GetLocale()]
    return strings and strings[key] or key
end })

-- Made by Kirchlive  Beta push not for Share or Curseforge
