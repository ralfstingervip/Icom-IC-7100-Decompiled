; ============================================================================
; Function: sub_296D7
; Address:  0x000296D7 - 0x00029717 (size=64 bytes, chunks=1)
; Callers (4):
;   <- 0x00021CE5 (sub_21CA8) [Code_Near_Call]
;   <- 0x00021D1B (sub_21CA8) [Code_Near_Call]
;   <- 0x00025865 (sub_25824) [Code_Near_Call]
;   <- 0x0002589B (sub_25824) [Code_Near_Call]
; ============================================================================

sub_296D7:
  ; XREF IN: 0x00021CE5(Code_Near_Call), 0x00021D1B(Code_Near_Call), 0x00025865(Code_Near_Call), 0x0002589B(Code_Near_Call)
  000296D7  42F5              sub     #0Fh, T1
  000296D9  5340              || mov T0, hi(AC0)
  000296DB  5C45              sfts    AC0, T1, AC1
  000296DD  1A0021            or      #0, AC1, AC2
  000296E0  10153E            sfts    AC1, #-2, AC0
  000296E3  2602              sub     AC0, AC2
  000296E5  7A0001A0          add     #1 << #16, AC2
  000296E9  4549              || sfts AR1, #-1
  000296EB  442A              mov     hi(AC2), AR2
  000296ED  3D00              || mov #0, AC0
  000296EF  10D53F            sfts    AC1, #-1, AC3
  000296F2  5E80              nop_16
loc_296F4:
  ; XREF IN: 0x00029712(Code_Near_Jump)
  000296F4  EC01CE            amar    *AR0, XAR4
  000296F7  2532              || add AC3, AC2
  000296F9  14A0C0            aadd    AR2, AR4
  000296FC  452B              || mov hi(AC2), AR3
  000296FE  309B              min     AR1, AR3
  00029700  26AB              sub     AR2, AR3
  00029702  421B              sub     #1, AR3
  00029704  52BC              mov     AR3, CSR
  00029706  2532              || add AC3, AC2
  00029708  442A              mov     hi(AC2), AR2
  0002970A  12A490            cmp     AR2 < AR1, TC1
  0002970D  4800              rpt     CSR
  0002970F  D68300            add     *AR4+, AC0
  00029712  0464DF            bcc     loc_296F4, TC1  ; XREF OUT: 0x000296F4:loc_296F4
  00029715  4804              ret
