; ============================================================================
; Function: sub_FFF3E8B4
; Address:  0xFFF3E8B4 - 0xFFF3E8BD (size=9 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0BC78 (sub_FFF0BBF7) [Code_Near_Call]
;   <- 0xFFF0BCAF (sub_FFF0BBF7) [Code_Near_Call]
;   <- 0xFFF2B4B1 (sub_FFF2B47F) [Code_Near_Call]
; ============================================================================

sub_FFF3E8B4:
  ; XREF IN: 0xFFF0BC78(Code_Near_Call), 0xFFF0BCAF(Code_Near_Call), 0xFFF2B4B1(Code_Near_Call)
  FFF3E8B4  FB42F8090000      mov.l   #byte_9F8, r4  ; XREF OUT: 0x000009F8:byte_9F8
  FFF3E8BA  B541              movu.b  14h[r4], r1
  FFF3E8BC  02                rts
