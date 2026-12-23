; ============================================================================
; Function: sub_FFF43A6F
; Address:  0xFFF43A6F - 0xFFF43A88 (size=25 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF35DFE (sub_FFF35D9B) [Code_Near_Call]
;   <- 0xFFF35F20 (sub_FFF35F20) [Code_Near_Call]
;   <- 0xFFF36297 (sub_FFF36295) [Code_Near_Call]
; ============================================================================

sub_FFF43A6F:
  ; XREF IN: 0xFFF35DFE(Code_Near_Call), 0xFFF35F20(Code_Near_Call), 0xFFF36297(Code_Near_Call)
  FFF43A6F  FB426BDB0000      mov.l   #byte_DB6B, r4  ; XREF OUT: 0x0000DB6B:byte_DB6B
  FFF43A75  B0C5              movu.b  2[r4], r5
  FFF43A77  6671              mov.l   #7, r1
  FFF43A79  6105              cmp     #0, r5
  FFF43A7B  210C              bne.b   loc_FFF43A87  ; XREF OUT: 0xFFF43A87:loc_FFF43A87
  FFF43A7D  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF43A83  B049              movu.b  1[r4], r1
  FFF43A85  64F1              and     #0Fh, r1
loc_FFF43A87:
  ; XREF IN: 0xFFF43A7B(Code_Near_Jump)
  FFF43A87  02                rts
