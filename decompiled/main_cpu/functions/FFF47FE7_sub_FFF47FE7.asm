; ============================================================================
; Function: sub_FFF47FE7
; Address:  0xFFF47FE7 - 0xFFF4801B (size=52 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4913B (sub_FFF46DA1) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF47F2A (sub_FFF47F2A) [Code_Near_Call]
;   -> 0xFFF48EA2 (sub_FFF48EA2) [Code_Near_Call]
; ============================================================================

sub_FFF47FE7:
  ; XREF IN: 0xFFF4913B(Code_Near_Call)
  FFF47FE7  6E68              pushm   r6-r8
  FFF47FE9  5B22              movu.b  r2, r2
  FFF47FEB  EF48              mov.l   r4, r8
  FFF47FED  EF16              mov.l   r1, r6
  FFF47FEF  393BFF            bsr.w   sub_FFF47F2A  ; XREF OUT: 0xFFF47F2A:sub_FFF47F2A
  FFF47FF2  6607              mov.l   #0, r7
  FFF47FF4  6101              cmp     #0, r1
  FFF47FF6  210C              bne.b   loc_FFF48002  ; XREF OUT: 0xFFF48002:loc_FFF48002
  FFF47FF8  EF61              mov.l   r6, r1
  FFF47FFA  39A80E            bsr.w   sub_FFF48EA2  ; XREF OUT: 0xFFF48EA2:sub_FFF48EA2
  FFF47FFD  6101              cmp     #0, r1
  FFF47FFF  1B                bne.s   loc_FFF48002  ; XREF OUT: 0xFFF48002:loc_FFF48002
  FFF48000  6617              mov.l   #1, r7
loc_FFF48002:
  ; XREF IN: 0xFFF47FF6(Code_Near_Jump), 0xFFF47FFF(Code_Near_Jump)
  FFF48002  5885              movu.b  [r8], r5
  FFF48004  6115              cmp     #1, r5
  FFF48006  2110              bne.b   loc_FFF48016  ; XREF OUT: 0xFFF48016:loc_FFF48016
  FFF48008  FB52A6E10000      mov.l   #byte_E1A6, r5  ; XREF OUT: 0x0000E1A6:byte_E1A6
  FFF4800E  F455              btst    #5, [r5].b
  FFF48010  1E                bne.s   loc_FFF48016  ; XREF OUT: 0xFFF48016:loc_FFF48016
  FFF48011  F055              bset    #5, [r5].b
  FFF48013  F88400            mov.b   #0, [r8]
loc_FFF48016:
  ; XREF IN: 0xFFF48006(Code_Near_Jump), 0xFFF48010(Code_Near_Jump)
  FFF48016  EF71              mov.l   r7, r1
  FFF48018  3F6803            rtsd    #0Ch, r6-r8
