#!/bin/bash
now=$(date +"%Y%m%d_%H%M")
deletion_dt=$(date --date "8 days ago" +"%Y%m%d")
migration_log_file="/opt/log/Data_Migration_Log/DataMigration_for_CB_NB_to_SCN_Cluster_$now.log"


rm -rf /opt/log/Data_Migration_Log/DataMigration_for_CB_NB_to_SCN_Cluster_$deletion_dt*.log

# Copy the latest log to proper log file name.log
cp /opt/log/Data_Migration_Log/DataMigration_for_CB_NB_to_SCN_Cluster_latest.log $migration_log_file
