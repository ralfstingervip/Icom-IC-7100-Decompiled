; ============================================================================
; Function: sub_FFF0C1C0
; Address:  0xFFF0C1C0 - 0xFFF0C1E9 (size=41 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0C1F5 (sub_FFF0C1E9) [Code_Near_Call]
;   <- 0xFFF0C208 (sub_FFF0C1FC) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF0C186 (sub_FFF0C186) [Code_Near_Call]
;   -> 0xFFF66283 (sub_FFF66283) [Code_Near_Call]
;   -> 0xFFF6F249 (sub_FFF6F249) [Code_Near_Call]
;   -> 0xFFF6F253 (sub_FFF6F253) [Code_Near_Call]
;   -> 0xFFF6D9C0 (sub_FFF6D9C0) [Code_Near_Jump]
; ============================================================================

sub_FFF0C1C0:
  ; XREF IN: 0xFFF0C1F5(Code_Near_Call), 0xFFF0C208(Code_Near_Call)
  FFF0C1C0  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0C1C6  6611              mov.l   #1, r1
  FFF0C1C8  F15811            bclr    #0, 11h[r5].b
  FFF0C1CB  F15F12            bclr    #7, 12h[r5].b
  FFF0C1CE  39B8FF            bsr.w   sub_FFF0C186  ; XREF OUT: 0xFFF0C186:sub_FFF0C186
  FFF0C1D1  6612              mov.l   #1, r2
  FFF0C1D3  EF21              mov.l   r2, r1
  FFF0C1D5  05AEA005          bsr.a   sub_FFF66283  ; XREF OUT: 0xFFF66283:sub_FFF66283
  FFF0C1D9  05703006          bsr.a   sub_FFF6F249  ; XREF OUT: 0xFFF6F249:sub_FFF6F249
  FFF0C1DD  6601              mov.l   #0, r1
  FFF0C1DF  05743006          bsr.a   sub_FFF6F253  ; XREF OUT: 0xFFF6F253:sub_FFF6F253
  FFF0C1E3  6601              mov.l   #0, r1
  FFF0C1E5  04DB1706          bra.a   sub_FFF6D9C0  ; XREF OUT: 0xFFF6D9C0:sub_FFF6D9C0
