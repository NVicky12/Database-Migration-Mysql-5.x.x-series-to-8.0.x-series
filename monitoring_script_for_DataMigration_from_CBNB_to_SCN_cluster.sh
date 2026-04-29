#!/bin/bash
##########################################CRON SYSTEM DEFAULT LOG CHECKING PARAMETERS#######################################################
# Directory containing cron files
LOG_DIR="/var/log"  # Replace if different

# Find the latest file, considering both "cron" and "cron-*"
LATEST_FILE=$(find "$LOG_DIR" -maxdepth 1 -type f \( -name "cron" -o -name "cron-*" \) -exec ls -1t {} + | head -n 1)

# Check if a file is found
if [ -z "$LATEST_FILE" ]; then
  echo "No cron files found in $LOG_DIR"
  exit 1
fi

# Define patterns for NB and CB
PATTERN="/opt/important_scripts/movescript_from_CBNB_traffictables_to_SC03_BI_traffictables_V2024Jul29.sh"
PATTERN_NB="--application-type='NB'"
PATTERN_CB="--application-type='CB'"

# Initialize counters for NB and CB occurrences
NB_DATE=""
CB_DATE=""

# Reverse the file and read line by line
while IFS= read -r line
do
  # Check if the line contains the script pattern and the 'NB' application-type
  if [[ "$line" == *"$PATTERN"* && "$line" == *"$PATTERN_NB"* ]]; then
    NB_DATE=$(echo $line | awk '{print $1, $2, $3}')
  fi

  # Check if the line contains the script pattern and the 'CB' application-type
  if [[ "$line" == *"$PATTERN"* && "$line" == *"$PATTERN_CB"* ]]; then
    CB_DATE=$(echo $line | awk '{print $1, $2, $3}')
  fi

  # If both dates are found, break out of the loop
  if [ -n "$NB_DATE" ] && [ -n "$CB_DATE" ]; then
    break
  fi
done < <(tac "$LATEST_FILE")
echo"#########################################################LEVEL OF CHECK 1#############################################################"
# Output the dates found
if [ -n "$NB_DATE" ]; then
  echo "LastTimeStamp when CronJob executed for Nieblestim Server: $NB_DATE"
else
  echo "CronJob date pattern not found in the latest cron file for the Chiobu Server: $LATEST_FILE"
fi

if [ -n "$CB_DATE" ]; then
  echo "LastTimeStamp when CronJob executed for Chiobu Server: $CB_DATE"
else
  echo "CronJob date pattern not found in the latest cron file for the Nieblestim Server: $LATEST_FILE"
fi

echo"#########################################################LEVEL OF CHECK 2#############################################################"
##########################################SCRIPT WRITING SYSTEM LOG CHECKING PARAMETERS#######################################################





####################For Nieblestim Server#################################




# File to check
LOG_FILE_NM="/opt/log/traffictables_to_SC03_BI/NB_traffictables_to_SC03_BI_latest.log"

#Wrapper Parameters Check:
if grep -q "Success: All checks passed." "$LOG_FILE_NM"; then
    echo "Wrapper Parameter Check Passed for Nieblestim Server: yes"
else
    echo "Wrapper Parameter Check Passed for Nieblestim Server: no"
fi

#Replication Started Check Parameter
if grep -q "Replication function started..." "$LOG_FILE_NM"; then
    echo "Replication Function Started for Nieblestim Server: yes"
	else
    echo "Replication Function Started for Nieblestim Server: no"
fi
	
	
#UPLOADING Parameters Check for Nieblestim Database for the ts_hourly and ts_daily tables of a rolling 7 days :
for i in {0..6}; do
  # Calculate the date for "now - i days" in the format %Y%m%d
  now=$(date -d "-$i day" +"%Y%m%d")
  
   if grep -q "Uploading .*ts_hourly_${now}.sql to database nieblestim" "$LOG_FILE_NM"; then
    echo "Uploading Status for  ts_hourly table in nieblestim database for the $i th date :OK($now)"
	else
    echo "Uploading Status for  ts_hourly table in nieblestim database for the $i th date :MISSING($now)"
  fi
  
  
  
  if grep -q "Uploading .*ts_daily_${now}.sql to database nieblestim" "$LOG_FILE_NM"; then
    echo "Uploading Status for  ts_daily table in nieblestim database for the $i th date :OK($now)"
  else
    echo "Uploading Status for  ts_daily table in nieblestim database for the $i th date :MISSING($now)"
  fi
  
  
done

#UPLOADED Parameters Check for Nieblestim Database for the ts_hourly and ts_daily tables of a rolling 7 days :
for i in {0..6}; do
  # Calculate the date for "now - i days" in the format %Y%m%d
  now=$(date -d "-$i day" +"%Y%m%d")
  
 
  if grep -q "Uploaded .*ts_hourly_${now}.sql to nieblestim database" "$LOG_FILE_NM"; then
    echo "Data uploaded for ts_hourly table in nieblestim database for the $i th date :OK($now)"
  else
    echo "Data uploaded for ts_hourly table in nieblestim database for the $i th date :MISSING($now)"
  fi
  if grep -q "Uploaded .*ts_daily_${now}.sql to nieblestim database" "$LOG_FILE_NM"; then
    echo "Data uploaded for ts_daily table in nieblestim database for the $i th date :OK($now)"
  else
    echo "Data uploaded for ts_daily table in nieblestim database for the $i th date :MISSING($now)"
  fi
done

#Replication Finished Check Parameter
if grep -q "Replication function finished..." "$LOG_FILE_NM"; then
    echo "Replication Function Finished for Nieblestim Server: yes"
	else
    echo "Replication Function Finished for Nieblestim Server: no"
fi

####################For Chiobu Server#################################

# File to check
LOG_FILE_CB="/opt/log/traffictables_to_SC03_BI/CB_traffictables_to_SC03_BI_latest.log"

#Wrapper Parameters Check:
if grep -q "Success: All checks passed." "$LOG_FILE_CB"; then
    echo "Wrapper Parameter Check Passed for Chiobu Server: yes"
else
    echo "Wrapper Parameter Check Passed for Chiobu Server: no"
fi


#Replication Started Check Parameter
if grep -q "Replication function started..." "$LOG_FILE_CB"; then
    echo "Replication Function Started for Chiobu Server: yes"
	else
    echo "Replication Function Started for Chiobu Server: no"
fi
	

#UPLOADING Parameters Check for Chiobu Database for the ts_hourly and ts_daily tables of a rolling 7 days :
for i in {0..6}; do
  # Calculate the date for "now - i days" in the format %Y%m%d
  now=$(date -d "-$i day" +"%Y%m%d")
  
   if grep -q "Uploading .*ts_hourly_${now}.sql to database chiobu" "$LOG_FILE_CB"; then
    echo "Uploading Status for  ts_hourly table in chiobu database for the $i th date :OK($now)"
	else
    echo "Uploading Status for  ts_hourly table in chiobu database for the $i th date :MISSING($now)"
  fi
  
  
  
  if grep -q "Uploading .*ts_daily_${now}.sql to database chiobu" "$LOG_FILE_CB"; then
    echo "Uploading Status for  ts_daily table in chiobu database for the $i th date :OK($now)"
  else
    echo "Uploading Status for  ts_daily table in chiobu database for the $i th date :MISSING($now)"
  fi
  
  
done

#UPLOADED Parameters Check for Chiobu Database for the ts_hourly and ts_daily tables of a rolling 7 days :
for i in {0..6}; do
  # Calculate the date for "now - i days" in the format %Y%m%d
  now=$(date -d "-$i day" +"%Y%m%d")
  
 
  if grep -q "Uploaded .*ts_hourly_${now}.sql to chiobu database" "$LOG_FILE_CB"; then
    echo "Data uploaded for ts_hourly table in chiobu database for the $i th date :OK($now)"
  else
    echo "Data uploaded for ts_hourly table in chiobu database for the $i th date :MISSING($now)"
  fi
  if grep -q "Uploaded .*ts_daily_${now}.sql to chiobu database" "$LOG_FILE_CB"; then
    echo "Data uploaded for ts_daily table in chiobu database for the $i th date :OK($now)"
  else
    echo "Data uploaded for ts_daily table in chiobu database for the $i th date :MISSING($now)"
  fi
done


#Replication Finished Check Parameter
if grep -q "Replication function finished..." "$LOG_FILE_CB"; then
    echo "Replication Function Finished for Chiobu Server: yes"
	else
    echo "Replication Function Finished for Chiobu Server: no"
fi

echo"#########################################################LEVEL OF CHECK 3#############################################################"

directory="/opt/sql_dump"
#########Nieblestim server origination side Check###############
for i in {0..6}; do
  date=$(date -d "-$i day" +"%Y%m%d")
  file="$directory/nieblestim_ts_daily_${date}.sql"
  
  if [[ -f "$file" ]]; then
    # Extract and count the rows, adding 1
    row_count=$(grep -oP 'INSERT INTO `ts_daily` VALUES.*' "$file" | grep -oP '\).*?\(' | wc -l | awk '{print $1 + 1}')
    echo "The Date is $date and the  File location is $file with a  Row Count of $row_count is on the origination side"
  else
    echo "The Date for $date with  File location   $file is not found."
  fi
done
for i in {0..6}; do
  date=$(date -d "-$i day" +"%Y%m%d")
  file="$directory/nieblestim_ts_hourly_${date}.sql"
  
  if [[ -f "$file" ]]; then
    # Extract and count the rows, adding 1
    row_count=$(grep -oP 'INSERT INTO `ts_hourly` VALUES.*' "$file" | grep -oP '\).*?\(' | wc -l | awk '{print $1 + 1}')
    echo "The Date is $date and the  File location is $file with a  Row Count of $row_count is on the origination side"
  else
    echo "The Date for $date with  File location   $file is not found."
  fi
done
#########Chiobu server origination side Check###############
for i in {0..6}; do
	date=$(date -d "-$i day" +"%Y%m%d")
  file="$directory/chiobu_ts_daily_${date}.sql"
  
  if [[ -f "$file" ]]; then
    # Extract and count the rows, adding 1
    row_count=$(grep -oP 'INSERT INTO `ts_daily` VALUES.*' "$file" | grep -oP '\).*?\(' | wc -l | awk '{print $1 + 1}')
    echo "The Date is $date and the  File location is $file with a  Row Count of $row_count is on the origination side"
  else
    echo "The Date for $date with  File location   $file is not found."
  fi
done
for i in {0..6}; do
  date=$(date -d "-$i day" +"%Y%m%d")
  file="$directory/chiobu_ts_hourly_${date}.sql"
  
  if [[ -f "$file" ]]; then
    # Extract and count the rows, adding 1
    row_count=$(grep -oP 'INSERT INTO `ts_hourly` VALUES.*' "$file" | grep -oP '\).*?\(' | wc -l | awk '{print $1 + 1}')
    echo "The Date is $date and the  File location is $file with a  Row Count of $row_count is on the origination side"
  else
    echo "The Date for $date with  File location   $file is not found."
  fi
done

#############################################################################################################

mysql_user="clusteradmin"
mysql_password="SCNCluster@8148751475"
mysql_host="103.24.159.187"
directory="/opt/sql_dump"
total_db_row_count_chiobu=0
total_file_row_count_chiobu=0
total_db_row_count_nieblestim=0
total_file_row_count_nieblestim=0
###### ts_daily Table for both Chiobu and Nieblstim

for i in {0..6}; do
    
    date=$(date -d "-$i day" +"%Y%m%d")
    file="$directory/chiobu_ts_daily_${date}.sql"
    
	
    if [[ -f "$file" ]]; then
        db_row_count_chiobu=$(mysql -u"$mysql_user" -p"$mysql_password" -h"$mysql_host" -e "SELECT COUNT(*) FROM chiobu.ts_daily WHERE cdr_dt = '${date}';" 2>/dev/null | tail -n 1)
        file_row_count_chiobu=$(grep -oP 'INSERT INTO `ts_daily` VALUES.*' "$file" | grep -oP '\).*?\(' | wc -l | awk '{print $1 + 1}')
		total_db_row_count_chiobu=$((total_db_row_count_chiobu + db_row_count_chiobu))
        total_file_row_count_chiobu=$((total_file_row_count_chiobu + file_row_count_chiobu))
        if [[ "$db_row_count_chiobu" -eq "$file_row_count_chiobu" ]]; then
            echo "Chiobu Database for the ts_daily table of the Date $date Row wise Count match is SAME"
			else
            diff_chiobu=$((db_row_count_chiobu - file_row_count_chiobu))
            diff_chiobu=${diff_chiobu#-}  # Absolute value of the difference
			
            if [[ "$diff_chiobu" -le 50 ]]; then
                echo "Chiobu Database for the ts_daily table of the Date  $date Row wise Count match is LAGGING"
				else
                echo "Chiobu Database for the ts_daily table of the Date $date Row wise Count match is MISMATCH"
			fi
		fi
  
        file_nieblestim="$directory/nieblestim_ts_daily_${date}.sql"
		
        if [[ -f "$file_nieblestim" ]]; then
		     db_row_count_nieblestim=$(mysql -u"$mysql_user" -p"$mysql_password" -h"$mysql_host" -e "SELECT COUNT(*) FROM nieblestim.ts_daily WHERE cdr_dt = '${date}';" 2>/dev/null | tail -n 1)
            file_row_count_nieblestim=$(grep -oP 'INSERT INTO `ts_daily` VALUES.*' "$file_nieblestim" | grep -oP '\).*?\(' | wc -l | awk '{print $1 + 1}')
			total_db_row_count_nieblestim=$((total_db_row_count_nieblestim + db_row_count_nieblestim))
            total_file_row_count_nieblestim=$((total_file_row_count_nieblestim + file_row_count_nieblestim))
            if [[ "$db_row_count_nieblestim" -eq "$file_row_count_nieblestim" ]]; then
                echo "Nieblestim Database for the ts_daily table of the Date $date Row wise Count match is SAME"
				else
                diff_nieblestim=$((db_row_count_nieblestim - file_row_count_nieblestim))
                diff_nieblestim=${diff_nieblestim#-} 
				
                if [[ "$diff_nieblestim" -le 50 ]]; then
                    echo "Nieblestim Database for the ts_daily table of the Date $date Row wise Count match is LAGGING"
					else
                    echo "Nieblestim Database for the ts_daily table of the Date $date Row wise Count match is MISMATCH"
				fi
			fi
			else
            echo "Nieblestim Database for the ts_daily table of the Date $date of File $file_nieblestim does not exist."
		fi
		else
        echo "Chiobu Database for the ts_daily table of the Date $date of File $file does not exist."
	fi
done

echo "Total  Row Count  for ts_daily Table for Chiobu on Destination Side: $total_db_row_count_chiobu"
echo "Total  Row Count  for ts_daily Table for Chiobu on Origination Side: $total_file_row_count_chiobu"
echo "Total  Row Count  for ts_daily Table for Nieblestim on Destination Side: $total_db_row_count_nieblestim"
echo "Total  Row Count  for ts_daily Table for Nieblestim on Origination Side: $total_file_row_count_nieblestim"


migration_margin_chiobu=$((total_db_row_count_chiobu - total_file_row_count_chiobu))
migration_margin_nieblestim=$((total_db_row_count_nieblestim - total_file_row_count_nieblestim))
# Function to categorize the migration margin
categorize_migration_margin() {
    local margin=$1
    local label=$2
    if [[ $margin -eq 0 ]]; then
        echo "$label: GOOD"
    elif [[ $margin -gt 0 ]]; then
        echo "$label: FINE"
    elif [[ $margin -lt 0 ]]; then
        margin=${margin#-}
        if [[ $margin -le 500 ]]; then
            echo "$label: NORMAL"
        elif [[ $margin -le 5000 ]]; then
            echo "$label: MODERATE LAG"
        elif [[ $margin -le 10000 ]]; then
            echo "$label: LAGGING"
        elif [[ $margin -le 30000 ]]; then
            echo "$label: CRITICAL"
        else
            echo "$label: MIGRATION NOT WORKING"
        fi
    fi
}
# Categorize results
categorize_migration_margin "$migration_margin_chiobu" "Chiobu Migration Status for ts_daily table"
categorize_migration_margin "$migration_margin_nieblestim" "Nieblestim Migration Status for ts_daily table"




###### ts_hourly Table for both Chiobu and Nieblstim


for i in {0..6}; do
    
    date=$(date -d "-$i day" +"%Y%m%d")
    file="$directory/chiobu_ts_hourly_${date}.sql"
    
	
    if [[ -f "$file" ]]; then
        db_row_count_chiobu=$(mysql -u"$mysql_user" -p"$mysql_password" -h"$mysql_host" -e "SELECT COUNT(*) FROM chiobu.ts_hourly WHERE cdr_dt = '${date}';" 2>/dev/null | tail -n 1)
        file_row_count_chiobu=$(grep -oP 'INSERT INTO `ts_hourly` VALUES.*' "$file" | grep -oP '\).*?\(' | wc -l | awk '{print $1 + 1}')
		total_db_row_count_chiobu=$((total_db_row_count_chiobu + db_row_count_chiobu))
        total_file_row_count_chiobu=$((total_file_row_count_chiobu + file_row_count_chiobu))
        if [[ "$db_row_count_chiobu" -eq "$file_row_count_chiobu" ]]; then
            echo "Chiobu Database for the ts_hourly table of the Date $date Row wise Count match is SAME"
			else
            diff_chiobu=$((db_row_count_chiobu - file_row_count_chiobu))
            diff_chiobu=${diff_chiobu#-}  # Absolute value of the difference
			
            if [[ "$diff_chiobu" -le 50 ]]; then
                echo "Chiobu Database for the ts_hourly table of the Date  $date Row wise Count match is LAGGING"
				else
                echo "Chiobu Database for the ts_hourly table of the Date $date Row wise Count match is MISMATCH"
			fi
		fi
        
        file_nieblestim="$directory/nieblestim_ts_hourly_${date}.sql"
		
        if [[ -f "$file_nieblestim" ]]; then
		    db_row_count_nieblestim=$(mysql -u"$mysql_user" -p"$mysql_password" -h"$mysql_host" -e "SELECT COUNT(*) FROM nieblestim.ts_hourly WHERE cdr_dt = '${date}';" 2>/dev/null | tail -n 1)
            file_row_count_nieblestim=$(grep -oP 'INSERT INTO `ts_hourly` VALUES.*' "$file_nieblestim" | grep -oP '\).*?\(' | wc -l | awk '{print $1 + 1}')
			total_db_row_count_nieblestim=$((total_db_row_count_nieblestim + db_row_count_nieblestim))
            total_file_row_count_nieblestim=$((total_file_row_count_nieblestim + file_row_count_nieblestim))
            if [[ "$db_row_count_nieblestim" -eq "$file_row_count_nieblestim" ]]; then
                echo "Nieblestim Database for the ts_hourly table of the Date $date Row wise Count match is SAME"
				else
                diff_nieblestim=$((db_row_count_nieblestim - file_row_count_nieblestim))
                diff_nieblestim=${diff_nieblestim#-} 
				
                if [[ "$diff_nieblestim" -le 50 ]]; then
                    echo "Nieblestim Database for the ts_hourly table of the Date $date Row wise Count match is LAGGING"
					else
                    echo "Nieblestim Database for the ts_hourly table of the Date $date Row wise Count match is MISMATCH"
				fi
			fi
			else
            echo "Nieblestim Database for the ts_hourly table of the Date $date of File $file_nieblestim does not exist."
		fi
		else
        echo "Chiobu Database for the ts_hourly table of the Date $date of File $file does not exist."
	fi
done

echo "Total  Row Count  for ts_hourly Table for Chiobu on Destination Side: $total_db_row_count_chiobu"
echo "Total  Row Count  for ts_hourly Table for Chiobu on Origination Side: $total_file_row_count_chiobu"
echo "Total  Row Count  for ts_hourly Table for Nieblestim on Destination Side: $total_db_row_count_nieblestim"
echo "Total  Row Count  for ts_hourly Table for Nieblestim on Origination Side: $total_file_row_count_nieblestim"


# Calculate Migration Margin
migration_margin_chiobu=$((total_db_row_count_chiobu - total_file_row_count_chiobu))
migration_margin_nieblestim=$((total_db_row_count_nieblestim - total_file_row_count_nieblestim))
# Function to categorize the migration margin
categorize_migration_margin() {
    local margin=$1
    local label=$2
    if [[ $margin -eq 0 ]]; then
        echo "$label: GOOD"
    elif [[ $margin -gt 0 ]]; then
        echo "$label: FINE"
    elif [[ $margin -lt 0 ]]; then
        margin=${margin#-}
        if [[ $margin -le 500 ]]; then
            echo "$label: NORMAL"
        elif [[ $margin -le 5000 ]]; then
            echo "$label: MODERATE LAG"
        elif [[ $margin -le 10000 ]]; then
            echo "$label: LAGGING"
        elif [[ $margin -le 30000 ]]; then
            echo "$label: CRITICAL"
        else
            echo "$label: MIGRATION NOT WORKING"
        fi
    fi
}
# Categorize results
categorize_migration_margin "$migration_margin_chiobu" "Chiobu Migration Status for ts_hourly table"
categorize_migration_margin "$migration_margin_nieblestim" "Nieblestim Migration Status for ts_hourly table"

