; ============================================================================
; Function: sub_FFF597C0
; Address:  0xFFF597C0 - 0xFFF597E1 (size=33 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF59832 (sub_FFF59803) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5926D (sub_FFF5926D) [Code_Near_Call]
;   -> 0xFFF59793 (sub_FFF59793) [Code_Near_Call]
; ============================================================================

sub_FFF597C0:
  ; XREF IN: 0xFFF59832(Code_Near_Call)
  FFF597C0  6E68              pushm   r6-r8
  FFF597C2  5F26              movu.w  r2, r6
  FFF597C4  EF18              mov.l   r1, r8
  FFF597C6  EF37              mov.l   r3, r7
  FFF597C8  76068403          cmp     #384h, r6
  FFF597CC  2310              bltu.b  loc_FFF597DC  ; XREF OUT: 0xFFF597DC:loc_FFF597DC
  FFF597CE  399FFA            bsr.w   sub_FFF5926D  ; XREF OUT: 0xFFF5926D:sub_FFF5926D
  FFF597D1  EF16              mov.l   r1, r6
  FFF597D3  EF81              mov.l   r8, r1
  FFF597D5  EF62              mov.l   r6, r2
  FFF597D7  5B73              movu.b  r7, r3
  FFF597D9  39BAFF            bsr.w   sub_FFF59793  ; XREF OUT: 0xFFF59793:sub_FFF59793
loc_FFF597DC:
  ; XREF IN: 0xFFF597CC(Code_Near_Jump)
  FFF597DC  EF61              mov.l   r6, r1
  FFF597DE  3F6803            rtsd    #0Ch, r6-r8
