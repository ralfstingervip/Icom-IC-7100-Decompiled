; ============================================================================
; Function: sub_FFF514C1
; Address:  0xFFF514C1 - 0xFFF514D1 (size=16 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2B660 (sub_FFF2B535) [Code_Near_Call]
;   <- 0xFFF2B69D (sub_FFF2B535) [Code_Near_Call]
; ============================================================================

sub_FFF514C1:
  ; XREF IN: 0xFFF2B660(Code_Near_Call), 0xFFF2B69D(Code_Near_Call)
  FFF514C1  FB42C40C0000      mov.l   #byte_CC4, r4  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF514C7  5945B4            movu.b  0B4h[r4], r5
  FFF514CA  6DC5              shll    #1Ch, r5
  FFF514CC  69E5              shlr    #1Eh, r5
  FFF514CE  5B51              movu.b  r5, r1
  FFF514D0  02                rts
