; ============================================================================
; Function: sub_FFF0E5BE
; Address:  0xFFF0E5BE - 0xFFF0E5D5 (size=23 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0E5F4 (sub_FFF0E5D5) [Code_Near_Call]
;   <- 0xFFF25B13 (sub_FFF25AA8) [Code_Near_Call]
; ============================================================================

sub_FFF0E5BE:
  ; XREF IN: 0xFFF0E5F4(Code_Near_Call), 0xFFF25B13(Code_Near_Call)
  FFF0E5BE  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0E5C4  EF14              mov.l   r1, r4
  FFF0E5C6  6611              mov.l   #1, r1
  FFF0E5C8  F55301            btst    #3, 1[r5].b
  FFF0E5CB  11                beq.s   loc_FFF0E5D4  ; XREF OUT: 0xFFF0E5D4:loc_FFF0E5D4
  FFF0E5CC  7704F0A546        cmp     #46A5F0h, r4
  FFF0E5D1  1B                bne.s   loc_FFF0E5D4  ; XREF OUT: 0xFFF0E5D4:loc_FFF0E5D4
  FFF0E5D2  6601              mov.l   #0, r1
loc_FFF0E5D4:
  ; XREF IN: 0xFFF0E5CB(Code_Near_Jump), 0xFFF0E5D1(Code_Near_Jump)
  FFF0E5D4  02                rts
