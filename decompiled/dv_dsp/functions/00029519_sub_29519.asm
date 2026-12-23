; ============================================================================
; Function: sub_29519
; Address:  0x00029519 - 0x0002955C (size=67 bytes, chunks=1)
; Callees (2):
;   -> 0x000244D7 (sub_244D7) [Code_Near_Call]
;   -> 0x000293A1 (sub_293A1) [Code_Near_Call]
; ============================================================================

sub_29519:
  00029519  5066              psh     T2
  0002951B  50D5              pshboth XAR5
  0002951D  50F5              pshboth XAR7
  0002951F  2256              mov     T1, T2
  00029521  EC01DE            amar    *AR0, XAR5
  00029524  3D35              || mov #3, T1
  00029526  EC21FE            amar    *AR1, XAR7
  00029529  3F48              || mov #-4, AR0
  0002952B  6C0244D7          call    sub_244D7  ; XREF OUT: 0x000244D7:sub_244D7
  0002952F  766BCA98          mov     #6BCAh, AR1
  00029533  129440            cmp     AR1 < T0, TC1
  00029536  C4A1              mov     T0, *AR5
  00029538  65E4              bcc     loc_29545, TC1  ; XREF OUT: 0x00029545:loc_29545
  0002953A  76107998          mov     #1079h, AR1
  0002953E  A04098            mov     mmap(@T0), AC0  ; XREF OUT: 0x00000040:MMR_T0
  00029541  4A04              b       loc_29549  ; XREF OUT: 0x00029549:loc_29549
  00029543  2F90              || max AR1, AC0
loc_29545:
  ; XREF IN: 0x00029538(Code_Near_Jump)
  00029545  766BCA08          mov     #6BCAh, AC0
loc_29549:
  ; XREF IN: 0x00029541(Code_Near_Jump)
  00029549  2204              mov     AC0, T0
  0002954B  C0A1              mov     AC0, *AR5
  0002954D  2365              || mov T2, T1
  0002954F  08FE4F            call    sub_293A1  ; XREF OUT: 0x000293A1:sub_293A1
  00029552  C4E1              mov     T0, *AR7
  00029554  50F4              popboth XAR7
  00029556  50D4              popboth XAR5
  00029558  5062              pop     T2
  0002955A  4804              ret
