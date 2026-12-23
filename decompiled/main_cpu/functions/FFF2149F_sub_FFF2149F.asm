; ============================================================================
; Function: sub_FFF2149F
; Address:  0xFFF2149F - 0xFFF214B1 (size=18 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF09B35 (sub_FFF09B14) [Code_Near_Call]
;   <- 0xFFF0A90E (sub_FFF0A900) [Code_Near_Call]
;   <- 0xFFF0FFF6 (sub_FFF0FFDE) [Code_Near_Call]
;   <- 0xFFF21600 (sub_FFF215E0) [Code_Near_Call]
;   <- 0xFFF27881 (sub_FFF27863) [Code_Near_Call]
; ============================================================================

sub_FFF2149F:
  ; XREF IN: 0xFFF09B35(Code_Near_Call), 0xFFF0A90E(Code_Near_Call), 0xFFF0FFF6(Code_Near_Call), 0xFFF21600(Code_Near_Call), 0xFFF27881(Code_Near_Call)
  FFF2149F  FB42C5B5F9FF      mov.l   #unk_FFF9B5C5, r4  ; XREF OUT: 0xFFF9B5C5:unk_FFF9B5C5
  FFF214A5  5B11              movu.b  r1, r1
  FFF214A7  FEC145            movu.b  [r1, r4], r5
  FFF214AA  7555FF            cmp     #-1, r5
  FFF214AD  FCDB11            scne.l  r1
  FFF214B0  02                rts
