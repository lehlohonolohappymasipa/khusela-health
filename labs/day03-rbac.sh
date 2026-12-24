sudo groupadd reception
sudo groupadd clinical
sudo useradd -m -G reception thandi
sudo useradd -m -G clinical sipho
id thandi; id sipho

sudo mkdir -p /srv/clinic/{appointments,records}
sudo chown root:reception /srv/clinic/appointments
sudo chown root:clinical /srv/clinic/records
sudo chmod 2770 /srv/clinic/appointments /srv/clinic/records
echo "FAKE chart: Test Person, BP 120/80" | sudo tee /srv/clinic/records/chart.txt
sudo chmod 640 /srv/clinic/records/chart.txt
ls -l /srv/clinic

sudo -u sipho cat /srv/clinic/records/chart.txt    # works
sudo -u thandi cat /srv/clinic/records/chart.txt   # denied
