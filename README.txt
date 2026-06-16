Log Cleaner
log_cleaner.sh is a field-grade, zero-fluff systems administration utility designed for Arch Linux. It safely purges active log data across both binary (systemd-journald) and text-based (/var/log/*) subsystems to immediately recover maximum disk space without disrupting active logging daemons or altering system configuration files.

Technical Mechanics
• Unlike destructive rm -rf methods which break open file descriptors and require system reboots, Log Cleaner utilizes precise truncation:
• Binary Subsystems: Forces a rotation of the current systemd journal and vacuums historical logs down to a 1-second threshold.
• Text Subsystems: Employs low-overhead stream redirection (cat /dev/null > file). This preserves the file handles of running applications (e.g., web servers, system daemons), ensuring they continue logging flawlessly without crashing or leaving orphaned, unlinked space on the disk.
• Kernel Logs: Flushes the active dmesg ring buffer.

Note on Performance: This utility targets disk space optimization on the root (/) partition. It does not manipulate system RAM or permanently disable system logging capabilities.

Deployment & Usage
Prerequisites
• Operating System: Arch Linux (or modern systemd-based Linux distributions).

Privileges: Root execution is mandatory to access and modify restricted system logs.

Execution
1. Make the script executable: chmod +x log_cleaner.sh
2. Execute with root privileges: sudo ./log_cleaner.sh

Legal Disclaimer
1. Acceptance of Risk
By executing this script, you acknowledge that you are performing high-privilege system modifications. This software interacts directly with system logs and kernel ring buffers. Improper deployment or modifications to this script could result in data loss, inability to perform forensic analysis on system events, or unexpected system behavior.

2. No Warranty
This software is provided "as is" and "with all faults," without warranty of any kind, express or implied, including but not limited to the warranties of merchantability, fitness for a particular purpose, and non-infringement.

3. Limitation of Liability
In no event shall the Developer or contributors be held legally liable for any direct, indirect, incidental, special, exemplary, or consequential damages (including, but not limited to, procurement of substitute goods or services; loss of use, data, or profits; or business interruption) however caused and on any theory of liability, whether in contract, strict liability, or tort (including negligence or otherwise) arising in any way out of the use of this software, even if advised of the possibility of such damage. You use this script entirely at your own risk.