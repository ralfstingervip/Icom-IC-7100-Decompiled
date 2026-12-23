; ============================================================================
; Function: sub_FFF0D32C
; Address:  0xFFF0D32C - 0xFFF0D343 (size=23 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0D0B2 (sub_FFF0D035) [Code_Near_Call]
;   <- 0xFFF0D0C4 (sub_FFF0D0C4) [Code_Near_Jump]
;   <- 0xFFF0D2FD (sub_FFF0D2FD) [Code_Near_Call]
; ============================================================================

sub_FFF0D32C:
  ; XREF IN: 0xFFF0D0B2(Code_Near_Call), 0xFFF0D0C4(Code_Near_Jump), 0xFFF0D2FD(Code_Near_Call)
  FFF0D32C  754533            mov.l   #33h, r5 ; '3'
  FFF0D32F  FD2015            mov.b   r5, [r1+]
  FFF0D332  754593            mov.l   #-6Dh, r5
  FFF0D335  FD2015            mov.b   r5, [r1+]
  FFF0D338  6605              mov.l   #0, r5
  FFF0D33A  FD2015            mov.b   r5, [r1+]
  FFF0D33D  F81401            mov.b   #1, [r1]
  FFF0D340  6211              add     #1, r1
  FFF0D342  02                rts
