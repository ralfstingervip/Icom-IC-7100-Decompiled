; ============================================================================
; Function: sub_FFF449D0
; Address:  0xFFF449D0 - 0xFFF449E7 (size=23 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1C71D (sub_FFF1C6B9) [Code_Near_Jump]
;   <- 0xFFF4DC2E (sub_FFF4DBF6) [Code_Near_Call]
; ============================================================================

sub_FFF449D0:
  ; XREF IN: 0xFFF1C71D(Code_Near_Jump), 0xFFF4DC2E(Code_Near_Call)
  FFF449D0  5B15              movu.b  r1, r5
  FFF449D2  6105              cmp     #0, r5
  FFF449D4  1A                bne.s   loc_FFF449DE  ; XREF OUT: 0xFFF449DE:loc_FFF449DE
  FFF449D5  FB527EDB0000      mov.l   #byte_DB7E, r5  ; XREF OUT: 0x0000DB7E:byte_DB7E
  FFF449DB  F05A              bclr    #2, [r5].b
  FFF449DD  02                rts
loc_FFF449DE:
  ; XREF IN: 0xFFF449D4(Code_Near_Jump)
  FFF449DE  FB527EDB0000      mov.l   #byte_DB7E, r5  ; XREF OUT: 0x0000DB7E:byte_DB7E
  FFF449E4  F052              bset    #2, [r5].b
  FFF449E6  02                rts
