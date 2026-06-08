Hooks:Add("LocalizationManagerPostInit", "LocalizationManagerPostInit_LobbyModFilter", function()
	LobbyModFilter:load_language("en_US.json")
	LobbyModFilter:load_language()
end)

Hooks:PostHook(GuiTweakData, "init", "GuiTweakDataPostInit_LobbyModFilter", function(self)
	table.insert(self.crime_net.sidebar, 3, {
		name_id = "lobbymodfilter_crimenet_sidebar",
		icon = "sidebar_filters",
		visible_callback = "clbk_visible_multiplayer",
		callback = "callback_lobbymodfilter_options"
	})
end)