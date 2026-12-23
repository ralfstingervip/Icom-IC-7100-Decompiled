; ============================================================================
; Function: sub_FFF65E99
; Address:  0xFFF65E99 - 0xFFF65EB8 (size=31 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF67024 (sub_FFF66F6B) [Code_Near_Call]
; ============================================================================

sub_FFF65E99:
  ; XREF IN: 0xFFF67024(Code_Near_Call)
  FFF65E99  5B35              movu.b  r3, r5
  FFF65E9B  EF14              mov.l   r1, r4
  FFF65E9D  6601              mov.l   #0, r1
  FFF65E9F  6105              cmp     #0, r5
  FFF65EA1  2116              bne.b   loc_FFF65EB7  ; XREF OUT: 0xFFF65EB7:loc_FFF65EB7
  FFF65EA3  712211            add     #11h, r2, r2
  FFF65EA6  E342              mov.l   r2, [r4]
  FFF65EA8  FB42A7160100      mov.l   #byte_116A7, r4  ; XREF OUT: 0x000116A7:byte_116A7
  FFF65EAE  5845              movu.b  [r4], r5
  FFF65EB0  6681              mov.l   #8, r1
  FFF65EB2  6105              cmp     #0, r5
  FFF65EB4  13                beq.s   loc_FFF65EB7  ; XREF OUT: 0xFFF65EB7:loc_FFF65EB7
  FFF65EB5  6691              mov.l   #9, r1
loc_FFF65EB7:
  ; XREF IN: 0xFFF65EA1(Code_Near_Jump), 0xFFF65EB4(Code_Near_Jump)
  FFF65EB7  02                rts
