local loaders = StatCompareLocaleLoaders
local locale = GetLocale()

loaders.enUS()
if locale ~= "enUS" and loaders[locale] then
	loaders[locale]()
end
StatCompareLocaleLoaders = nil
