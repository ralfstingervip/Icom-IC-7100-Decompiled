; ============================================================================
; Function: sub_FFF503AE
; Address:  0xFFF503AE - 0xFFF503E4 (size=54 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF50184 (sub_FFF50063) [Code_Near_Call]
;   <- 0xFFF501E9 (sub_FFF50063) [Code_Near_Call]
;   <- 0xFFF50211 (sub_FFF50063) [Code_Near_Call]
;   <- 0xFFF50260 (sub_FFF50063) [Code_Near_Call]
;   <- 0xFFF50378 (sub_FFF50320) [Code_Near_Call]
;   <- 0xFFF5042B (sub_FFF504F8) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF52DB6 (sub_FFF52DB6) [Code_Near_Call]
;   -> 0xFFF52E06 (sub_FFF52E06) [Code_Near_Call]
; ============================================================================

sub_FFF503AE:
  ; XREF IN: 0xFFF50184(Code_Near_Call), 0xFFF501E9(Code_Near_Call), 0xFFF50211(Code_Near_Call), 0xFFF50260(Code_Near_Call), 0xFFF50378(Code_Near_Call), 0xFFF5042B(Code_Near_Call)
  FFF503AE  7EA6              push.l  r6
  FFF503B0  5B26              movu.b  r2, r6
  FFF503B2  5B15              movu.b  r1, r5
  FFF503B4  EF61              mov.l   r6, r1
  FFF503B6  6115              cmp     #1, r5
  FFF503B8  1E                bne.s   loc_FFF503BE  ; XREF OUT: 0xFFF503BE:loc_FFF503BE
  FFF503B9  05FD2900          bsr.a   sub_FFF52DB6  ; XREF OUT: 0xFFF52DB6:sub_FFF52DB6
  FFF503BD  0D                bra.s   loc_FFF503C2  ; XREF OUT: 0xFFF503C2:loc_FFF503C2
loc_FFF503BE:
  ; XREF IN: 0xFFF503B8(Code_Near_Jump)
  FFF503BE  05482A00          bsr.a   sub_FFF52E06  ; XREF OUT: 0xFFF52E06:sub_FFF52E06
loc_FFF503C2:
  ; XREF IN: 0xFFF503BD(Code_Near_Jump)
  FFF503C2  6106              cmp     #0, r6
  FFF503C4  210F              bne.b   loc_FFF503D3  ; XREF OUT: 0xFFF503D3:loc_FFF503D3
  FFF503C6  FB520EE90000      mov.l   #byte_E90E, r5  ; XREF OUT: 0x0000E90E:byte_E90E
  FFF503CC  F056              bset    #6, [r5].b
  FFF503CE  F05F              bclr    #7, [r5].b
  FFF503D0  3F6601            rtsd    #4, r6-r6
loc_FFF503D3:
  ; XREF IN: 0xFFF503C4(Code_Near_Jump)
  FFF503D3  6116              cmp     #1, r6
  FFF503D5  210C              bne.b   loc_FFF503E1  ; XREF OUT: 0xFFF503E1:loc_FFF503E1
  FFF503D7  FB520EE90000      mov.l   #byte_E90E, r5  ; XREF OUT: 0x0000E90E:byte_E90E
  FFF503DD  F057              bset    #7, [r5].b
  FFF503DF  F05E              bclr    #6, [r5].b
loc_FFF503E1:
  ; XREF IN: 0xFFF503D5(Code_Near_Jump)
  FFF503E1  3F6601            rtsd    #4, r6-r6
