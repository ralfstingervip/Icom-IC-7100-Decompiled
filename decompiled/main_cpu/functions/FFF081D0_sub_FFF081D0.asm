; ============================================================================
; Function: sub_FFF081D0
; Address:  0xFFF081D0 - 0xFFF081E9 (size=25 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF2BE08 (sub_FFF2BE08) [Code_Near_Call]
; ============================================================================

sub_FFF081D0:
  ; XREF IN: 0xFFF7D6E4(Data_Offset)
  FFF081D0  6601              mov.l   #0, r1
  FFF081D2  0B                bra.s   loc_FFF081D5  ; XREF OUT: 0xFFF081D5:loc_FFF081D5
loc_FFF081D3:
  ; XREF IN: 0xFFF7D6F4(Data_Offset)
  FFF081D3  6611              mov.l   #1, r1
loc_FFF081D5:
  ; XREF IN: 0xFFF081D2(Code_Near_Jump)
  FFF081D5  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF081DB  CB514001          mov.b   r1, 140h[r5]
  FFF081DF  7541C4            mov.l   #-3Ch, r1
  FFF081E2  05263C02          bsr.a   sub_FFF2BE08  ; XREF OUT: 0xFFF2BE08:sub_FFF2BE08
  FFF081E6  6601              mov.l   #0, r1
  FFF081E8  02                rts
