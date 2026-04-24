ian@ian-PORTEGE-Z930:~$ ./setup_lorenz_atmos_fortran.sh 
[1/5] Installinlorenzg gfortran if needed...
[sudo] password for ian:           
Hit:1 http://au.archive.ubuntu.com/ubuntu noble InRelease
Hit:2 http://au.archive.ubuntu.com/ubuntu noble-updates InRelease          
Hit:3 http://au.archive.ubuntu.com/ubuntu noble-backports InRelease        
Hit:4 https://brave-browser-apt-release.s3.brave.com stable InRelease      
Hit:5 http://security.ubuntu.com/ubuntu noble-security InRelease           
Hit:6 https://packages.zorinos.com/stable noble InRelease                  
Hit:7 https://packages.zorinos.com/patches noble InRelease                 
Hit:8 https://packages.zorinos.com/apps noble InRelease
Hit:9 https://packages.zorinos.com/drivers noble InRelease
Hit:10 https://ppa.launchpadcontent.net/zorinos/apps/ubuntu noble InRelease
Hit:11 https://ppa.launchpadcontent.net/zorinos/drivers/ubuntu noble InRelease
Hit:12 https://ppa.launchpadcontent.net/zorinos/patches/ubuntu noble InRelease
Hit:13 https://ppa.launchpadcontent.net/zorinos/stable/ubuntu noble InRelease
Reading package lists... Done
Building dependency tree... Done
Reading state information... Done
27 packages can be upgraded. Run 'apt list --upgradable' to see them.
Reading package lists... Done
Building dependency tree... Done
Reading state information... Done
gfortran is already the newest version (4:13.2.0-7ubuntu1).
make is already the newest version (4.3-4.1build2).
make set to manually installed.
0 to upgrade, 0 to newly install, 0 to remove and 27 not to upgrade.
[2/5] Creating project directory...
[3/5] Writing Fortran source...
[4/5] Writing Makefile...
[5/5] Building and running...
gfortran -O2 -Wall -Wextra -std=f2008 lorenz_atmos_demo.f90 -o lorenz_atmos_demo
./lorenz_atmos_demo
 Lorenz atmospheric convection demo complete.
 Output written to: lorenz_output.csv
 Columns: step,time,x1,y1,z1,x2,y2,z2,separation
 Try plotting x1 versus z1, or separation versus time.

First 10 lines of output:
step,time,x1,y1,z1,x2,y2,z2,separation
       0,     0.00000,    1.00000000E+00,    1.00000000E+00,    1.00000000E+00,    1.00000100E+00,    1.00000000E+00,    1.00000000E+00,    1.00000000E-06
       1,     0.01000,    1.01256719E+00,    1.25991780E+00,    9.84890972E-01,    1.01256811E+00,    1.25991806E+00,    9.84890984E-01,    9.52797006E-07
       2,     0.02000,    1.04882371E+00,    1.52399713E+00,    9.73114220E-01,    1.04882458E+00,    1.52399762E+00,    9.73114248E-01,    9.97096147E-07
       3,     0.03000,    1.10720885E+00,    1.79830989E+00,    9.65158951E-01,    1.10720970E+00,    1.79831061E+00,    9.65158999E-01,    1.10656304E-06
       4,     0.04000,    1.18686802E+00,    2.08854014E+00,    9.61737225E-01,    1.18686886E+00,    2.08854108E+00,    9.61737296E-01,    1.25902890E-06
       5,     0.05000,    1.28755706E+00,    2.40015446E+00,    9.63806064E-01,    1.28755792E+00,    2.40015562E+00,    9.63806165E-01,    1.44163754E-06
       6,     0.06000,    1.40957066E+00,    2.73854561E+00,    9.72608170E-01,    1.40957156E+00,    2.73854699E+00,    9.72608307E-01,    1.64884946E-06
       7,     0.07000,    1.55369006E+00,    3.10915397E+00,    9.89731122E-01,    1.55369102E+00,    3.10915558E+00,    9.89731305E-01,    1.87947462E-06
       8,     0.08000,    1.72114638E+00,    3.51756946E+00,    1.01718652E+00,    1.72114741E+00,    3.51757131E+00,    1.01718676E+00,    2.13471436E-06

Done.
CSV file location:
/home/ian/lorenz_atmos_demo
lorenz_output.csv
ian@ian-PORTEGE-Z930:~$ 


