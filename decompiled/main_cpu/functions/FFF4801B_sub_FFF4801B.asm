; ============================================================================
; Function: sub_FFF4801B
; Address:  0xFFF4801B - 0xFFF4804F (size=52 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4919C (sub_FFF46DA1) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF47EA3 (sub_FFF47EA3) [Code_Near_Call]
;   -> 0xFFF48EDC (sub_FFF48EDC) [Code_Near_Call]
; ============================================================================

sub_FFF4801B:
  ; XREF IN: 0xFFF4919C(Code_Near_Call)
  FFF4801B  6E68              pushm   r6-r8
  FFF4801D  5B22              movu.b  r2, r2
  FFF4801F  EF48              mov.l   r4, r8
  FFF48021  EF16              mov.l   r1, r6
  FFF48023  3980FE            bsr.w   sub_FFF47EA3  ; XREF OUT: 0xFFF47EA3:sub_FFF47EA3
  FFF48026  6607              mov.l   #0, r7
  FFF48028  6101              cmp     #0, r1
  FFF4802A  210C              bne.b   loc_FFF48036  ; XREF OUT: 0xFFF48036:loc_FFF48036
  FFF4802C  EF61              mov.l   r6, r1
  FFF4802E  39AE0E            bsr.w   sub_FFF48EDC  ; XREF OUT: 0xFFF48EDC:sub_FFF48EDC
  FFF48031  6101              cmp     #0, r1
  FFF48033  1B                bne.s   loc_FFF48036  ; XREF OUT: 0xFFF48036:loc_FFF48036
  FFF48034  6617              mov.l   #1, r7
loc_FFF48036:
  ; XREF IN: 0xFFF4802A(Code_Near_Jump), 0xFFF48033(Code_Near_Jump)
  FFF48036  5885              movu.b  [r8], r5
  FFF48038  6115              cmp     #1, r5
  FFF4803A  2110              bne.b   loc_FFF4804A  ; XREF OUT: 0xFFF4804A:loc_FFF4804A
  FFF4803C  FB52A6E10000      mov.l   #byte_E1A6, r5  ; XREF OUT: 0x0000E1A6:byte_E1A6
  FFF48042  F456              btst    #6, [r5].b
  FFF48044  1E                bne.s   loc_FFF4804A  ; XREF OUT: 0xFFF4804A:loc_FFF4804A
  FFF48045  F056              bset    #6, [r5].b
  FFF48047  F88400            mov.b   #0, [r8]
loc_FFF4804A:
  ; XREF IN: 0xFFF4803A(Code_Near_Jump), 0xFFF48044(Code_Near_Jump)
  FFF4804A  EF71              mov.l   r7, r1
  FFF4804C  3F6803            rtsd    #0Ch, r6-r8
