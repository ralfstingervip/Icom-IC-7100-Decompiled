; ============================================================================
; Function: sub_FFF5910A
; Address:  0xFFF5910A - 0xFFF59139 (size=47 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF506AA (sub_FFF506A8) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF59771 (sub_FFF59771) [Code_Near_Jump]
; ============================================================================

sub_FFF5910A:
  ; XREF IN: 0xFFF506AA(Code_Near_Call)
  FFF5910A  FB1299C70000      mov.l   #byte_C799, r1  ; XREF OUT: 0x0000C799:byte_C799
  FFF59110  FB3A0807          mov.l   #708h, r3
  FFF59114  7542FF            mov.l   #-1, r2
  FFF59117  7F88              sstr.b
  FFF59119  FB12A1CE0000      mov.l   #byte_CEA1, r1  ; XREF OUT: 0x0000CEA1:byte_CEA1
  FFF5911F  754332            mov.l   #32h, r3 ; '2'
  FFF59122  7542FF            mov.l   #-1, r2
  FFF59125  7F88              sstr.b
  FFF59127  FB12D3CE0000      mov.l   #byte_CED3, r1  ; XREF OUT: 0x0000CED3:byte_CED3
  FFF5912D  754371            mov.l   #71h, r3 ; 'q'
  FFF59130  6602              mov.l   #0, r2
  FFF59132  7F88              sstr.b
  FFF59134  6601              mov.l   #0, r1
  FFF59136  383B06            bra.w   sub_FFF59771  ; XREF OUT: 0xFFF59771:sub_FFF59771
