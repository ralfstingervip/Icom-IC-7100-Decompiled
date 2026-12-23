; ============================================================================
; Function: sub_FFF1FF53
; Address:  0xFFF1FF53 - 0xFFF1FF70 (size=29 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1FF44 (sub_FFF1FF44) [Code_Near_Call]
; ============================================================================

sub_FFF1FF53:
  ; XREF IN: 0xFFF1FF44(Code_Near_Call)
  FFF1FF53  FB4211C10000      mov.l   #byte_C111, r4  ; XREF OUT: 0x0000C111:byte_C111
  FFF1FF59  5845              movu.b  [r4], r5
  FFF1FF5B  6105              cmp     #0, r5
  FFF1FF5D  2010              beq.b   loc_FFF1FF6D  ; XREF OUT: 0xFFF1FF6D:loc_FFF1FF6D
  FFF1FF5F  6015              sub     #1, r5
  FFF1FF61  C345              mov.b   r5, [r4]
  FFF1FF63  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1FF69  F056              bset    #6, [r5].b
  FFF1FF6B  F054              bset    #4, [r5].b
loc_FFF1FF6D:
  ; XREF IN: 0xFFF1FF5D(Code_Near_Jump)
  FFF1FF6D  6601              mov.l   #0, r1
  FFF1FF6F  02                rts
