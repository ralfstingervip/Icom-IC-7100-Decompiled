; ============================================================================
; Function: sub_FFF1ED2E
; Address:  0xFFF1ED2E - 0xFFF1ED5E (size=48 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1EDB8 (sub_FFF1EDB0) [Code_Near_Call]
; ============================================================================

sub_FFF1ED2E:
  ; XREF IN: 0xFFF1EDB8(Code_Near_Call), 0xFFF08723(Data_Offset)
  FFF1ED2E  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF1ED34  5A45B105          movu.b  5B1h[r4], r5
  FFF1ED38  6105              cmp     #0, r5
  FFF1ED3A  200E              beq.b   loc_FFF1ED48  ; XREF OUT: 0xFFF1ED48:loc_FFF1ED48
  FFF1ED3C  FB4297C70000      mov.l   #byte_C797, r4  ; XREF OUT: 0x0000C797:byte_C797
  FFF1ED42  CB415F09          mov.b   r1, 95Fh[r4]
  FFF1ED46  2E0D              bra.b   loc_FFF1ED53  ; XREF OUT: 0xFFF1ED53:loc_FFF1ED53
loc_FFF1ED48:
  ; XREF IN: 0xFFF1ED3A(Code_Near_Jump)
  FFF1ED48  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1ED4E  7C01              btst    #0, r1
  FFF1ED50  FCE052            bmgeu   #0, [r5].b
loc_FFF1ED53:
  ; XREF IN: 0xFFF1ED46(Code_Near_Jump)
  FFF1ED53  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1ED59  F056              bset    #6, [r5].b
  FFF1ED5B  F054              bset    #4, [r5].b
  FFF1ED5D  02                rts
