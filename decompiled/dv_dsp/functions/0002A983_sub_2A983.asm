; ============================================================================
; Function: sub_2A983
; Address:  0x0002A983 - 0x0002A9B6 (size=51 bytes, chunks=1)
; Callers (2):
;   <- 0x0002A9D5 (sub_2A9B6) [Code_Near_Call]
;   <- 0x0002A9EB (sub_2A9B6) [Code_Near_Call]
; ============================================================================

sub_2A983:
  ; XREF IN: 0x0002A9D5(Code_Near_Call), 0x0002A9EB(Code_Near_Call)
  0002A983  3C49              mov     #4, AR1
  0002A985  124890            cmp     T0 >= AR1, TC1
  0002A988  66E4              bcc     loc_2A997, TC1  ; XREF OUT: 0x0002A997:loc_2A997
  0002A98A  76FFC498          mov     #-3Ch, AR1
  0002A98E  A04098            mov     mmap(@T0), AC0  ; XREF OUT: 0x00000040:MMR_T0
  0002A991  2E90              max     AR1, AC0
  0002A993  4A02              b       loc_2A999  ; XREF OUT: 0x0002A999:loc_2A999
  0002A995  2305              || mov AC0, T1
loc_2A997:
  ; XREF IN: 0x0002A988(Code_Near_Jump)
  0002A997  3C35              mov     #3, T1
loc_2A999:
  ; XREF IN: 0x0002A993(Code_Near_Jump)
  0002A999  7AAA160A          mov     #-55EAh << #16, AC0
  0002A99D  104700            sftl    AC0, #0, AC1
  0002A9A0  7A73CA0A          mov     #73CAh << #16, AC0
  0002A9A4  100537            sfts    AC0, #-9
  0002A9A7  7A08001A          mov     #800h << #16, AC1
  0002A9AB  5714              || mac AC1, T1, AC0, AC0
  0002A9AD  100509            sfts    AC0, #9
  0002A9B0  2610              sub     AC1, AC0
  0002A9B2  4404              mov     hi(AC0), T0
  0002A9B4  4804              ret
