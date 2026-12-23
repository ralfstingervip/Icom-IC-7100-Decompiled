; ============================================================================
; Function: sub_FFF21631
; Address:  0xFFF21631 - 0xFFF2165E (size=45 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0A5D6 (sub_FFF0A5A9) [Code_Near_Call]
;   <- 0xFFF21724 (sub_FFF216C7) [Code_Near_Call]
; ============================================================================

sub_FFF21631:
  ; XREF IN: 0xFFF0A5D6(Code_Near_Call), 0xFFF21724(Code_Near_Call)
  FFF21631  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF21637  5A45B105          movu.b  5B1h[r4], r5
  FFF2163B  6105              cmp     #0, r5
  FFF2163D  200D              beq.b   loc_FFF2164A  ; XREF OUT: 0xFFF2164A:loc_FFF2164A
  FFF2163F  FB4297C70000      mov.l   #byte_C797, r4  ; XREF OUT: 0x0000C797:byte_C797
  FFF21645  CB416109          mov.b   r1, 961h[r4]
  FFF21649  0A                bra.s   loc_FFF21653  ; XREF OUT: 0xFFF21653:loc_FFF21653
loc_FFF2164A:
  ; XREF IN: 0xFFF2163D(Code_Near_Jump)
  FFF2164A  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF21650  C75143            mov.b   r1, 43h[r5]
loc_FFF21653:
  ; XREF IN: 0xFFF21649(Code_Near_Jump)
  FFF21653  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF21659  F057              bset    #7, [r5].b
  FFF2165B  F054              bset    #4, [r5].b
  FFF2165D  02                rts
