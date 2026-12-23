; ============================================================================
; Function: sub_FFF24E94
; Address:  0xFFF24E94 - 0xFFF24EA9 (size=21 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF05D92 (sub_FFF05D70) [Code_Near_Jump]
;   <- 0xFFF54ABC (sub_FFF549D4) [Code_Near_Call]
;   <- 0xFFF54B83 (sub_FFF549D4) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF24E5B (sub_FFF24E5B) [Code_Near_Call]
;   -> 0xFFF24E64 (sub_FFF24E64) [Code_Near_Call]
; ============================================================================

sub_FFF24E94:
  ; XREF IN: 0xFFF05D92(Code_Near_Jump), 0xFFF54ABC(Code_Near_Call), 0xFFF54B83(Code_Near_Call)
  FFF24E94  39C7FF            bsr.w   sub_FFF24E5B  ; XREF OUT: 0xFFF24E5B:sub_FFF24E5B
  FFF24E97  6101              cmp     #0, r1
  FFF24E99  200F              beq.b   loc_FFF24EA8  ; XREF OUT: 0xFFF24EA8:loc_FFF24EA8
  FFF24E9B  6601              mov.l   #0, r1
  FFF24E9D  39C7FF            bsr.w   sub_FFF24E64  ; XREF OUT: 0xFFF24E64:sub_FFF24E64
  FFF24EA0  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF24EA6  F054              bset    #4, [r5].b
loc_FFF24EA8:
  ; XREF IN: 0xFFF24E99(Code_Near_Jump)
  FFF24EA8  02                rts
