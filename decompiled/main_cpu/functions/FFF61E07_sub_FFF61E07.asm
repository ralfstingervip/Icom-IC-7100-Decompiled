; ============================================================================
; Function: sub_FFF61E07
; Address:  0xFFF61E07 - 0xFFF61E2D (size=38 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF61E64 (sub_FFF61E2D) [Code_Near_Call]
;   <- 0xFFF61E6D (sub_FFF61E2D) [Code_Near_Call]
; ============================================================================

sub_FFF61E07:
  ; XREF IN: 0xFFF61E64(Code_Near_Call), 0xFFF61E6D(Code_Near_Call)
  FFF61E07  EF25              mov.l   r2, r5
  FFF61E09  FD2015            mov.b   r5, [r1+]
  FFF61E0C  772500FF00        and     #0FF00h, r5
  FFF61E11  6885              shlr    #8, r5
  FFF61E13  FD2015            mov.b   r5, [r1+]
  FFF61E16  EF25              mov.l   r2, r5
  FFF61E18  74250000FF00      and     #0FF0000h, r5
  FFF61E1E  7422000000FF      and     #-1000000h, r2
  FFF61E24  6905              shlr    #10h, r5
  FFF61E26  6982              shlr    #18h, r2
  FFF61E28  C315              mov.b   r5, [r1]
  FFF61E2A  801A              mov.b   r2, 1[r1]
  FFF61E2C  02                rts
