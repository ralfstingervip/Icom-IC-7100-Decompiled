; ============================================================================
; Function: sub_249EC
; Address:  0x000249EC - 0x00024A39 (size=77 bytes, chunks=1)
; Callers (1):
;   <- 0x00023B4F (sub_23A2B) [Code_Near_Call]
; Callees (1):
;   -> 0x00024152 (sub_24152) [Code_Near_Call]
; ============================================================================

sub_249EC:
  ; XREF IN: 0x00023B4F(Code_Near_Call)
  000249EC  3876              psh     T3, T2
  000249EE  50D5              pshboth XAR5
  000249F0  50E5              pshboth XAR6
  000249F2  50F5              pshboth XAR7
  000249F4  3C00              mov     #0, AC0
  000249F6  EC01DE            amar    *AR0, XAR5
  000249F9  2358              || mov T1, AR0
  000249FB  EC41FE            amar    *AR2, XAR7
  000249FE  47A3              || bset M40
  00024A00  224E              mov     T0, AR6
  00024A02  4D7F              || rpt #7Fh
  00024A04  ED2300            add     dbl(*AR1+), AC0
  00024A07  100900            mant    AC0, AC0
  00024A0A  2448              add     T0, AR0
  00024A0C  4405              mov     hi(AC0), T1
  00024A0E  6315              bcc     loc_24A16, T1 != #0  ; XREF OUT: 0x00024A16:loc_24A16
  00024A10  3ED8              mov     #-0Dh, AR0
  00024A12  7668DB58          mov     #68DBh, T1
loc_24A16:
  ; XREF IN: 0x00024A0E(Code_Near_Jump)
  00024A16  3C00              mov     #0, AC0
  00024A18  4D7F              || rpt #7Fh
  00024A1A  EDA300            add     dbl(*AR5+), AC0
  00024A1D  100900            mant    AC0, AC0
  00024A20  224D              mov     T0, AR5
  00024A22  22E4              mov     AR6, T0
  00024A24  24D4              add     AR5, T0
  00024A26  ECE19E            amar    *AR7, XAR1
  00024A29  47A2              || bclr M40
  00024A2B  6C024152          call    sub_24152  ; XREF OUT: 0x00024152:sub_24152
  00024A2F  50F4              popboth XAR7
  00024A31  50E4              popboth XAR6
  00024A33  50D4              popboth XAR5
  00024A35  3A76              pop     T3, T2
  00024A37  4804              ret
