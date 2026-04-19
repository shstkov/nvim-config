return {
	cmd = { 'clangd' },
	filetypes = {
		'c',
		'cpp',
		'h',
		'hpp'
	},
	root_markers = {
		'.vcxproj',
		'.vcxproj.filters',
		'.vcxproj.user',
        'CMakeLists.txt',
	},
}
