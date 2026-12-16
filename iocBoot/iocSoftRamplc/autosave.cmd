# Save and restore setup

save_restoreSet_status_prefix("$(P)$(R)")
dbLoadRecords("$(TOP)/db/save_restoreStatus.db", "P=$(P)$(R)")

save_restoreSet_Debug(0)

save_restoreSet_IncompleteSetsOk(0)
save_restoreSet_DatedBackupFiles(1)

save_restoreSet_NumSeqFiles(3)
save_restoreSet_SeqPeriodInSeconds(300)

set_savefile_path("/opt", "autosave")

set_pass0_restoreFile("$(P)$(R)_settings.sav")
set_pass1_restoreFile("$(P)$(R)_settings.sav")

set_requestfile_path(".")

# Autosave setup after IOC initialization

afterIocRunning create_monitor_set("ioc.req", 30, "P=$(P), R=$(R)")
afterIocRunning set_savefile_name("ioc.req", "$(P)$(R)_settings.sav")
