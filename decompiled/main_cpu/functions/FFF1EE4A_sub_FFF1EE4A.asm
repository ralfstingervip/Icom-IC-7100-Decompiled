; ============================================================================
; Function: sub_FFF1EE4A
; Address:  0xFFF1EE4A - 0xFFF1EE5B (size=17 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EDE8 (sub_FFF1EDE8) [Code_Near_Call]
; ============================================================================

sub_FFF1EE4A:
  ; XREF IN: 0xFFF1EE36(Data_Offset)
  FFF1EE4A  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1EE50  F451              btst    #1, [r5].b
  FFF1EE52  FCDB10            sceq.l  r1
  FFF1EE55  3993FF            bsr.w   sub_FFF1EDE8  ; XREF OUT: 0xFFF1EDE8:sub_FFF1EDE8
  FFF1EE58  6601              mov.l   #0, r1
  FFF1EE5A  02                rts
