; ============================================================================
; Function: sub_FFF211C6
; Address:  0xFFF211C6 - 0xFFF211EB (size=37 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF24EDF (sub_FFF24EDF) [Code_Near_Call]
; ============================================================================

sub_FFF211C6:
  ; XREF IN: 0xFFF2117C(Data_Offset)
  FFF211C6  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF211CC  FCE85F            bnot    #2, [r5].b
  FFF211CF  F452              btst    #2, [r5].b
  FFF211D1  14                beq.s   loc_FFF211D5  ; XREF OUT: 0xFFF211D5:loc_FFF211D5
  FFF211D2  6665              mov.l   #6, r5
  FFF211D4  0B                bra.s   loc_FFF211D7  ; XREF OUT: 0xFFF211D7:loc_FFF211D7
loc_FFF211D5:
  ; XREF IN: 0xFFF211D1(Code_Near_Jump)
  FFF211D5  6675              mov.l   #7, r5
loc_FFF211D7:
  ; XREF IN: 0xFFF211D4(Code_Near_Jump)
  FFF211D7  FB42FCAE0000      mov.l   #byte_AEFC, r4  ; XREF OUT: 0x0000AEFC:byte_AEFC
  FFF211DD  C345              mov.b   r5, [r4]
  FFF211DF  754264            mov.l   #64h, r2 ; 'd'
  FFF211E2  6651              mov.l   #5, r1
  FFF211E4  05FB3C00          bsr.a   sub_FFF24EDF  ; XREF OUT: 0xFFF24EDF:sub_FFF24EDF
  FFF211E8  6641              mov.l   #4, r1
  FFF211EA  02                rts
