; ============================================================================
; Function: sub_FFF7A1A1
; Address:  0xFFF7A1A1 - 0xFFF7A1B8 (size=23 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF7A213 (sub_FFF7A1B8) [Code_Near_Call]
;   <- 0xFFF7A21C (sub_FFF7A1B8) [Code_Near_Call]
; ============================================================================

sub_FFF7A1A1:
  ; XREF IN: 0xFFF7A213(Code_Near_Call), 0xFFF7A21C(Code_Near_Call)
  FFF7A1A1  C021              mov.b   [r2], [r1]
  FFF7A1A3  B02D              movu.b  1[r2], r5
  FFF7A1A5  75253F            and     #3Fh, r5 ; '?'
  FFF7A1A8  801D              mov.b   r5, 1[r1]
  FFF7A1AA  B02D              movu.b  1[r2], r5
  FFF7A1AC  7625C000          and     #0C0h, r5
  FFF7A1B0  6C25              shll    #2, r5
  FFF7A1B2  552502            or      2[r2], r5
  FFF7A1B5  901D              mov.w   r5, 2[r1]
  FFF7A1B7  02                rts
