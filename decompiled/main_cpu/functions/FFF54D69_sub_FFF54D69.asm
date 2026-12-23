; ============================================================================
; Function: sub_FFF54D69
; Address:  0xFFF54D69 - 0xFFF54D93 (size=42 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF348A8 (sub_FFF34866) [Code_Near_Call]
;   <- 0xFFF54528 (sub_FFF54525) [Code_Near_Call]
;   <- 0xFFF54C92 (sub_FFF54BD1) [Code_Near_Call]
;   <- 0xFFF5C1BF (sub_FFF5C180) [Code_Near_Call]
;   <- 0xFFF5C1FE (sub_FFF5C1D3) [Code_Near_Call]
; ============================================================================

sub_FFF54D69:
  ; XREF IN: 0xFFF348A8(Code_Near_Call), 0xFFF54528(Code_Near_Call), 0xFFF54C92(Code_Near_Call), 0xFFF5C1BF(Code_Near_Call), 0xFFF5C1FE(Code_Near_Call)
  FFF54D69  6605              mov.l   #0, r5
  FFF54D6B  FB42E8F10000      mov.l   #byte_F1E8, r4  ; XREF OUT: 0x0000F1E8:byte_F1E8
  FFF54D71  C345              mov.b   r5, [r4]
  FFF54D73  FB42E7F10000      mov.l   #byte_F1E7, r4  ; XREF OUT: 0x0000F1E7:byte_F1E7
  FFF54D79  C345              mov.b   r5, [r4]
  FFF54D7B  FB42E6F10000      mov.l   #byte_F1E6, r4  ; XREF OUT: 0x0000F1E6:byte_F1E6
  FFF54D81  5845              movu.b  [r4], r5
  FFF54D83  6105              cmp     #0, r5
  FFF54D85  200D              beq.b   loc_FFF54D92  ; XREF OUT: 0xFFF54D92:loc_FFF54D92
  FFF54D87  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF54D8D  F054              bset    #4, [r5].b
  FFF54D8F  F84400            mov.b   #0, [r4]
loc_FFF54D92:
  ; XREF IN: 0xFFF54D85(Code_Near_Jump)
  FFF54D92  02                rts
