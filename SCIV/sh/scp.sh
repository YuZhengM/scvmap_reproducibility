source_path="/public/home/lcq/yuzhengmin/data/keti"
target_path="/mnt/data3/workspace/SCVdb"
username="${username}"
ip="${ip}"

# TRS
scp -r "$source_path/database/sc_variant_sciv/table/trs" "$username@$ip:$target_path/data/data/"
scp -r "$source_path/database/sc_variant_sciv/table/trs_big" "$username@$ip:$target_path/data/data/download/"

scp -r "$source_path/database/sc_variant_sciv/table/trait_variant_overlap/sample" "$username@$ip:$target_path/mysql/mysqlfile/trait_sample/"
scp -r "$source_path/database/sc_variant_sciv/table/trait_variant_overlap/trait" "$username@$ip:$target_path/mysql/mysqlfile/trait_sample/"
