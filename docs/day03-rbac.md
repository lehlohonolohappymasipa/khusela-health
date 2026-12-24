What Worked
sipho reading /srv/clinic/records/chart.txt (Step 3, when /srv/clinic was 755): sipho belongs to the clinical group, which matches the root:clinical group ownership on chart.txt (640, so group has r--), and he could traverse /srv and /srv/clinic (x bit present).

Creating files inside each role's folder (with 2770 setgid): Members of reception can write in /srv/clinic/appointments, and members of clinical can write in /srv/clinic/records, with new files inheriting the folder's group.

Restoring /srv/clinic to 755 (Step 4): Re-enabled traversal (x) for non-owner users so authorized staff could reach their subfolders again.

What Was Denied
thandi reading /srv/clinic/records/chart.txt (Step 3): Blocked with Permission denied.

sipho reading /srv/clinic/records/chart.txt during Step 4 (chmod 700 /srv/clinic): Blocked with Permission denied, even though his group (clinical) and the file permissions (640) had not changed.

Why
Role mismatch (thandi): thandi is in reception, not clinical, and chart.txt (640) gives 0 (---) to "others." Linux stops at the first matching identity class.

Parent-directory traversal (sipho in Step 4): Linux requires execute/traverse (x) permission on every ancestor directory in a path (/srv, /srv/clinic, /srv/clinic/records) before it even evaluates permissions on the target file. Setting /srv/clinic to 700 (rwx------) restricted entry to root only, locking sipho out before he could reach records/chart.txt.
