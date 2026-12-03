#!/bin/bash
source /mnt/d/Mtysi_Yashkoldina/MTUSI_Projects/python_lab_08/run/lib.sh
cd ~/linux_lab
run "printf '#!/bin/bash\n\necho \"Hello from Linux\"\n' > scripts/hello.sh"
run cat scripts/hello.sh
run ./scripts/hello.sh
run ls -l scripts/hello.sh
run chmod u+x scripts/hello.sh
run ./scripts/hello.sh
