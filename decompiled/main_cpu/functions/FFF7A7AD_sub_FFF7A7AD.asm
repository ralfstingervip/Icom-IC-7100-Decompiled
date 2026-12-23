; ============================================================================
; Function: sub_FFF7A7AD
; Address:  0xFFF7A7AD - 0xFFF7A7C5 (size=24 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF7A848 (sub_FFF7A7C5) [Code_Near_Call]
;   <- 0xFFF7A851 (sub_FFF7A7C5) [Code_Near_Call]
; ============================================================================

sub_FFF7A7AD:
  ; XREF IN: 0xFFF7A848(Code_Near_Call), 0xFFF7A851(Code_Near_Call)
  FFF7A7AD  C021              mov.b   [r2], [r1]
  FFF7A7AF  B82D              movu.w  2[r2], r5
  FFF7A7B1  B02C              movu.b  1[r2], r4
  FFF7A7B3  76250003          and     #300h, r5
  FFF7A7B7  75243F            and     #3Fh, r4 ; '?'
  FFF7A7BA  6A25              shar    #2, r5
  FFF7A7BC  5745              or      r4, r5
  FFF7A7BE  801D              mov.b   r5, 1[r1]
  FFF7A7C0  B82D              movu.w  2[r2], r5
  FFF7A7C2  8095              mov.b   r5, 2[r1]
  FFF7A7C4  02                rts
