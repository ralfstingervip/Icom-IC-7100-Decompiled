; ============================================================================
; Function: sub_FFF56713
; Address:  0xFFF56713 - 0xFFF56724 (size=17 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF34391 (sub_FFF34336) [Code_Near_Call]
; ============================================================================

sub_FFF56713:
  ; XREF IN: 0xFFF34391(Code_Near_Call)
  FFF56713  5B24              movu.b  r2, r4
  FFF56715  FB2211430000      mov.l   #byte_4311, r2  ; XREF OUT: 0x00004311:byte_4311
  FFF5671B  6C34              shll    #3, r4
  FFF5671D  4B42              add     r4, r2
  FFF5671F  6683              mov.l   #8, r3
  FFF56721  7F8F              smovf
  FFF56723  02                rts
