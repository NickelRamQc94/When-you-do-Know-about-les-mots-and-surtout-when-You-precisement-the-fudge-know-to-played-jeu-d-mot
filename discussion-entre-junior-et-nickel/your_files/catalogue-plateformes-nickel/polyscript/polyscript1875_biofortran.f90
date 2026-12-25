! BioFortran — noeuds froids 1875 URL (concepts bioinformatiques juxtaposes)
! gfortran -O2 -o biofortran polyscript1875_biofortran.f90 && ./biofortran liens-externes.csv
program biofortran
  implicit none
  character(len=4096) :: line, path
  integer :: ios, total, https, http, unit
  total = 0; https = 0; http = 0
  call get_command_argument(1, path)
  if (len_trim(path) == 0) path = '../../inventaire-jeux-de-mots-54-depots/liens-externes.csv'
  open(newunit=unit, file=trim(path), status='old', action='read', iostat=ios)
  if (ios /= 0) then; print *, 'VERDICT: FAIL (fichier)'; stop 1; end if
  read(unit, '(A)', iostat=ios) line  ! en-tete
  do
    read(unit, '(A)', iostat=ios) line
    if (ios /= 0) exit
    if (len_trim(line) == 0) cycle
    total = total + 1
    if (line(1:1) == '"') line = line(2:)
    if (line(1:8) == 'https://' .or. line(1:8) == 'Https://') https = https + 1
    if (line(1:7) == 'http://' .or. line(1:7) == 'Http://') http = http + 1
  end do
  close(unit)
  print *, 'N1 total=', total, ' N2 https=', https, ' http=', http
  if (total == 1875 .and. https == 1752 .and. http == 123) then
    print *, 'VERDICT: PASS'
  else
    print *, 'VERDICT: FAIL'; stop 1
  end if
end program biofortran
