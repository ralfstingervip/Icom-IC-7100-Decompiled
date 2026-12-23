; ============================================================================
; Function: sub_FFF79AF7
; Address:  0xFFF79AF7 - 0xFFF79B1D (size=38 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF79B62 (sub_FFF79B1D) [Code_Near_Call]
;   <- 0xFFF79B6A (sub_FFF79B1D) [Code_Near_Call]
;   <- 0xFFF79D09 (sub_FFF79CFD) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF716AC (sub_FFF716AC) [Code_Near_Call]
;   -> 0xFFF71A8D (sub_FFF71A8D) [Code_Near_Call]
; ============================================================================

sub_FFF79AF7:
  ; XREF IN: 0xFFF79B62(Code_Near_Call), 0xFFF79B6A(Code_Near_Call), 0xFFF79D09(Code_Near_Call)
  FFF79AF7  7EA6              push.l  r6
  FFF79AF9  6606              mov.l   #0, r6
  FFF79AFB  EF61              mov.l   r6, r1
  FFF79AFD  05AF7BFF          bsr.a   sub_FFF716AC  ; XREF OUT: 0xFFF716AC:sub_FFF716AC
  FFF79B01  6101              cmp     #0, r1
  FFF79B03  2912              blt.b   loc_FFF79B15  ; XREF OUT: 0xFFF79B15:loc_FFF79B15
  FFF79B05  FB22F42B0000      mov.l   #byte_2BF4, r2  ; XREF OUT: 0x00002BF4:byte_2BF4
  FFF79B0B  6601              mov.l   #0, r1
  FFF79B0D  05807FFF          bsr.a   sub_FFF71A8D  ; XREF OUT: 0xFFF71A8D:sub_FFF71A8D
  FFF79B11  6101              cmp     #0, r1
  FFF79B13  2805              bge.b   loc_FFF79B18  ; XREF OUT: 0xFFF79B18:loc_FFF79B18
loc_FFF79B15:
  ; XREF IN: 0xFFF79B03(Code_Near_Jump)
  FFF79B15  FB66FF            mov.l   #-1, r6
loc_FFF79B18:
  ; XREF IN: 0xFFF79B13(Code_Near_Jump)
  FFF79B18  EF61              mov.l   r6, r1
  FFF79B1A  3F6601            rtsd    #4, r6-r6
