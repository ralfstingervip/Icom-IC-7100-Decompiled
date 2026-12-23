; ============================================================================
; Function: sub_FFF5322B
; Address:  0xFFF5322B - 0xFFF53238 (size=13 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF10F35 (sub_FFF10F2B) [Code_Near_Call]
;   <- 0xFFF344B2 (sub_FFF344AC) [Code_Near_Call]
;   <- 0xFFF38B78 (sub_FFF38B74) [Code_Near_Call]
;   <- 0xFFF38B93 (sub_FFF38B8F) [Code_Near_Call]
; ============================================================================

sub_FFF5322B:
  ; XREF IN: 0xFFF10F35(Code_Near_Call), 0xFFF344B2(Code_Near_Call), 0xFFF38B78(Code_Near_Call), 0xFFF38B93(Code_Near_Call)
  FFF5322B  FB5262EB0000      mov.l   #byte_EB62, r5  ; XREF OUT: 0x0000EB62:byte_EB62
  FFF53231  F55788            btst    #7, 88h[r5].b
  FFF53234  FCDB11            scne.l  r1
  FFF53237  02                rts
