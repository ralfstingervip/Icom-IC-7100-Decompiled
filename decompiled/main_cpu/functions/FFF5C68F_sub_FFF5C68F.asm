; ============================================================================
; Function: sub_FFF5C68F
; Address:  0xFFF5C68F - 0xFFF5C69E (size=15 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3C98A (sub_FFF3C971) [Code_Near_Call]
; ============================================================================

sub_FFF5C68F:
  ; XREF IN: 0xFFF3C98A(Code_Near_Call)
  FFF5C68F  FB4227150100      mov.l   #byte_11527, r4  ; XREF OUT: 0x00011527:byte_11527
  FFF5C695  5845              movu.b  [r4], r5
  FFF5C697  7555FF            cmp     #-1, r5
  FFF5C69A  FCDB11            scne.l  r1
  FFF5C69D  02                rts
