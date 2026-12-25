! Correspondance nœuds froids (audit ../nickel-link-audit/cold_logic_nodes.py) :
!   N1-Sequence=Bio.Seq/SeqRecord  N2-Alphabet=https+alphabet IRI
!   N3-Motif=handles  N4-Alignement=doublons  N5-Phylogenie=categories
!   N6-Transcription=TSV/CSV/JSON  N7-Traduction=types/provenance
!   N8-DensiteGC=densite caracteres  N9-IntegriteMutation=SHA-256 scelle
!   MemoireChromeActiveDynamique=registre faits verifies / notes (concept Nickel).
! Ce script implemente le sous-ensemble falsifiable N1,N2,N4,N5,N7 ;
! l'audit complet des 9 noeuds est cold_logic_nodes.py.
! BioFortran — validation falsifiable du catalogue des plateformes de Nickel.
! Compilation : gfortran -std=f2018 -O2 -o nickel_links_biofortran &
!                 nickel_links_biofortran.f90
! Usage       : ./nickel_links_biofortran [chemin/nickel-links.tsv]
! Défaut      : ../nickel-links.tsv (lancer depuis bio-scripts/).
! Mêmes assertions que le kit. Verdict PASS/FAIL, exit 0/1.
! NOTE : écrit et relu, NON exécuté dans l'environnement de production
! (gfortran absent). À compiler pour reproduire.
program nickel_links_biofortran
  implicit none
  integer, parameter :: NCAT = 8, MAXURL = 512, LINELEN = 8192
  character(len=32), parameter :: CATS(NCAT) = [character(len=32) :: &
       "GitHub", "Hugging Face", "Medium", "YouTube", "Suno", &
       "Google Drive/Docs/Colab", "Réseaux sociaux", &
       "Ressources secondaires"]
  integer, parameter :: EXPECTED(NCAT) = [55, 18, 25, 18, 6, 67, 15, 25]
  integer, parameter :: EXP_TOTAL = 229, EXP_PROFIL = 23
  integer, parameter :: EXP_RESS = 206, EXP_ZERO = 11

  character(len=LINELEN) :: line, path
  character(len=LINELEN) :: fields(6)
  character(len=1024) :: urls(MAXURL)
  integer :: counts(NCAT), total, n_profil, n_ress, n_zero, failures
  integer :: unit, ios, i, j, occ, nfields
  logical :: known

  path = "../nickel-links.tsv"
  if (command_argument_count() >= 1) call get_command_argument(1, path)

  counts = 0; total = 0; n_profil = 0; n_ress = 0; n_zero = 0; failures = 0
  open (newunit=unit, file=trim(path), status="old", action="read", &
        iostat=ios)
  if (ios /= 0) then
     write (*, '(A)') "FAIL: catalogue illisible: " // trim(path)
     write (*, '(A)') "VERDICT: FAIL"
     stop 1
  end if
  read (unit, '(A)', iostat=ios) line   ! en-tête
  do
     read (unit, '(A)', iostat=ios) line
     if (ios /= 0) exit
     if (len_trim(line) == 0) cycle
     call split_tabs(line, fields, nfields)
     if (nfields < 6) then
        failures = failures + 1
        cycle
     end if
     total = total + 1
     known = .false.
     do i = 1, NCAT
        if (trim(fields(1)) == trim(CATS(i))) then
           counts(i) = counts(i) + 1
           known = .true.
        end if
     end do
     if (.not. known) failures = failures + 1
     select case (trim(fields(4)))
     case ("profil")
        n_profil = n_profil + 1
     case ("ressource")
        n_ress = n_ress + 1
     case default
        failures = failures + 1
     end select
     if (.not. starts_https(trim(fields(3)))) failures = failures + 1
     if (index(trim(fields(3)), " ") > 0) failures = failures + 1
     if (total <= MAXURL) urls(total) = normalize(trim(fields(3)))
     read (fields(5), *, iostat=ios) occ
     if (ios /= 0) then
        failures = failures + 1
     else if (occ == 0 .and. len_trim(fields(6)) == 0) then
        n_zero = n_zero + 1
     end if
     if (len_trim(fields(1)) == 0 .or. len_trim(fields(2)) == 0) &
        failures = failures + 1
  end do
  close (unit)

  do i = 1, min(total, MAXURL)
     do j = i + 1, min(total, MAXURL)
        if (trim(urls(i)) == trim(urls(j))) failures = failures + 1
     end do
  end do
  if (total /= EXP_TOTAL) failures = failures + 1
  do i = 1, NCAT
     if (counts(i) /= EXPECTED(i)) failures = failures + 1
  end do
  if (n_profil /= EXP_PROFIL .or. n_ress /= EXP_RESS) failures = failures + 1
  if (n_zero /= EXP_ZERO) failures = failures + 1

  write (*, '(A)') "BioFortran: " // trim(path)
  write (*, '(A,I0,A)') "  total=", total, " (attendu 229)"
  do i = 1, NCAT
     write (*, '(A,A,A,I0,A,I0,A)') "  ", trim(CATS(i)), ": ", counts(i), &
          " (attendu ", EXPECTED(i), ")"
  end do
  write (*, '(A,I0,A,I0)') "  profil=", n_profil, " ressource=", n_ress
  write (*, '(A,I0,A)') "  sans provenance=", n_zero, " (attendu 11)"
  if (failures > 0) then
     write (*, '(A)') "VERDICT: FAIL"
     stop 1
  end if
  write (*, '(A)') "VERDICT: PASS"

contains

  subroutine split_tabs(s, out, n)
    character(len=*), intent(in) :: s
    character(len=*), intent(out) :: out(6)
    integer, intent(out) :: n
    integer :: start, k, tab
    out = ""; n = 0; start = 1
    do k = 1, 5
       tab = index(s(start:), achar(9))
       if (tab == 0) exit
       n = n + 1
       out(n) = s(start:start + tab - 2)
       start = start + tab
    end do
    n = n + 1
    out(n) = s(start:)
  end subroutine split_tabs

  logical function starts_https(u)
    character(len=*), intent(in) :: u
    character(len=8) :: head
    integer :: k, c
    starts_https = .false.
    if (len_trim(u) < 8) return
    head = u(1:8)
    do k = 1, 8
       c = iachar(head(k:k))
       if (c >= iachar('A') .and. c <= iachar('Z')) &
          head(k:k) = achar(c + 32)
    end do
    starts_https = (head == "https://")
  end function starts_https

  function normalize(u) result(v)
    character(len=*), intent(in) :: u
    character(len=1024) :: v
    integer :: k, c, last
    v = u
    last = len_trim(v)
    if (last > 0 .and. v(last:last) == "/") v(last:last) = " "
    do k = 1, len_trim(v)
       c = iachar(v(k:k))
       if (c >= iachar('A') .and. c <= iachar('Z')) v(k:k) = achar(c + 32)
    end do
  end function normalize

end program nickel_links_biofortran
