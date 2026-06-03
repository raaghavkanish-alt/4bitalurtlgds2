import klayout.db as db

ly = db.Layout()

options = db.LoadLayoutOptions()
options.lefdef_config.read_lef_with_def = True
options.lefdef_config.lef_files = [
    "/home/kanish/alufourbit_new/sky130hd.tlef",
    "/home/kanish/alufourbit_new/sky130_fd_sc_hd.lef"
]

ly.read("/home/kanish/alufourbit_new/alu_routed.def", options)
ly.write("/home/kanish/alufourbit_new/alu.gds")
print("GDS written successfully!")
