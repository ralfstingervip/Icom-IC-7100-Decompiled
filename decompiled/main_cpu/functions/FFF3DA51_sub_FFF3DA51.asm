; ============================================================================
; Function: sub_FFF3DA51
; Address:  0xFFF3DA51 - 0xFFF3DA5F (size=14 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF08387 (sub_FFF08385) [Code_Near_Call]
;   <- 0xFFF083AC (sub_FFF08385) [Code_Near_Call]
;   <- 0xFFF083D9 (sub_FFF083D1) [Code_Near_Call]
;   <- 0xFFF210E3 (sub_FFF210C1) [Code_Near_Call]
;   <- 0xFFF3DBBC (sub_FFF3DBB2) [Code_Near_Call]
; ============================================================================

sub_FFF3DA51:
  ; XREF IN: 0xFFF08387(Code_Near_Call), 0xFFF083AC(Code_Near_Call), 0xFFF083D9(Code_Near_Call), 0xFFF210E3(Code_Near_Call), 0xFFF3DBBC(Code_Near_Call)
  FFF3DA51  FB42B2360000      mov.l   #byte_36B2, r4  ; XREF OUT: 0x000036B2:byte_36B2
  FFF3DA57  5845              movu.b  [r4], r5
  FFF3DA59  6105              cmp     #0, r5
  FFF3DA5B  FCDB11            scne.l  r1
  FFF3DA5E  02                rts
