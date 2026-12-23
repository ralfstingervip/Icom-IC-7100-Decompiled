; ============================================================================
; Function: sub_FFF2B1CD
; Address:  0xFFF2B1CD - 0xFFF2B1FC (size=47 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0555F (sub_FFF0551D) [Code_Near_Call]
;   <- 0xFFF0557A (sub_FFF0551D) [Code_Near_Call]
;   <- 0xFFF0B193 (sub_FFF0B146) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF2AF36 (sub_FFF2AF36) [Code_Near_Call]
;   -> 0xFFF2B285 (sub_FFF2B285) [Code_Near_Call]
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
;   -> 0xFFF299C5 (sub_FFF299C5) [Code_Near_Call]
; ============================================================================

sub_FFF2B1CD:
  ; XREF IN: 0xFFF0555F(Code_Near_Call), 0xFFF0557A(Code_Near_Call), 0xFFF0B193(Code_Near_Call)
  FFF2B1CD  6E68              pushm   r6-r8
  FFF2B1CF  5B17              movu.b  r1, r7
  FFF2B1D1  5B26              movu.b  r2, r6
  FFF2B1D3  EF71              mov.l   r7, r1
  FFF2B1D5  EF62              mov.l   r6, r2
  FFF2B1D7  EF38              mov.l   r3, r8
  FFF2B1D9  395DFD            bsr.w   sub_FFF2AF36  ; XREF OUT: 0xFFF2AF36:sub_FFF2AF36
  FFF2B1DC  6101              cmp     #0, r1
  FFF2B1DE  2115              bne.b   loc_FFF2B1F3  ; XREF OUT: 0xFFF2B1F3:loc_FFF2B1F3
  FFF2B1E0  EF71              mov.l   r7, r1
  FFF2B1E2  EF62              mov.l   r6, r2
  FFF2B1E4  39A100            bsr.w   sub_FFF2B285  ; XREF OUT: 0xFFF2B285:sub_FFF2B285
  FFF2B1E7  754359            mov.l   #59h, r3 ; 'Y'
  FFF2B1EA  EF82              mov.l   r8, r2
  FFF2B1EC  05C2C3FE          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF2B1F0  3F6803            rtsd    #0Ch, r6-r8
loc_FFF2B1F3:
  ; XREF IN: 0xFFF2B1DE(Code_Near_Jump)
  FFF2B1F3  EF81              mov.l   r8, r1
  FFF2B1F5  05D0E7FF          bsr.a   sub_FFF299C5  ; XREF OUT: 0xFFF299C5:sub_FFF299C5
  FFF2B1F9  3F6803            rtsd    #0Ch, r6-r8
