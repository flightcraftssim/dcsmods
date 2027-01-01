declare_plugin("BAM",
{
	dirName           = current_mod_path,
	displayName       = _("BAM"),
	shortName         = "BAM",
	version           = "0.7.0",
	state             = "installed",
	info              = _("Spanish Navy Buque de Accion Maritima, P-41 Meteoro to P-46 Furor"),
	encyclopedia_path = current_mod_path .. "/Encyclopedia",
})

mount_vfs_liveries_path(current_mod_path .. "/Liveries")
mount_vfs_model_path   (current_mod_path .. "/Shapes")
mount_vfs_texture_path (current_mod_path .. "/Textures")
mount_vfs_sound_path   (current_mod_path .. "/Sounds")

dofile(current_mod_path .. "/Database/db_ships.lua")

plugin_done()
