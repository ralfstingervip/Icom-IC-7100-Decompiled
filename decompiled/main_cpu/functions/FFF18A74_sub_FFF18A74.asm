; ============================================================================
; Function: sub_FFF18A74
; Address:  0xFFF18A74 - 0xFFF18AF5 (size=129 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BE4F (sub_FFF1B9B1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF363A5 (sub_FFF363A5) [Code_Near_Jump]
; ============================================================================

sub_FFF18A74:
  ; XREF IN: 0xFFF1BE4F(Code_Near_Call)
  FFF18A74  FB52B9B50000      mov.l   #byte_B5B9, r5  ; XREF OUT: 0x0000B5B9:byte_B5B9
  FFF18A7A  FB12B3C20000      mov.l   #byte_C2B3, r1  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF18A80  F453              btst    #3, [r5].b
  FFF18A82  FCDB52            scgeu.l r5
  FFF18A85  591224            movu.b  24h[r1], r2
  FFF18A88  EF54              mov.l   r5, r4
  FFF18A8A  FB5240D90000      mov.l   #byte_D940, r5  ; XREF OUT: 0x0000D940:byte_D940
  FFF18A90  FB328C070000      mov.l   #byte_78C, r3  ; XREF OUT: 0x0000078C:byte_78C
  FFF18A96  F55121            btst    #1, 21h[r5].b
  FFF18A99  FCDB50            sceq.l  r5
  FFF18A9C  6102              cmp     #0, r2
  FFF18A9E  2021              beq.b   loc_FFF18ABF  ; XREF OUT: 0xFFF18ABF:loc_FFF18ABF
  FFF18AA0  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF18AA6  F15402            bset    #4, 2[r5].b
  FFF18AA9  F15302            bset    #3, 2[r5].b
  FFF18AAC  F15D02            bclr    #5, 2[r5].b
  FFF18AAF  FB5280B90000      mov.l   #byte_B980, r5  ; XREF OUT: 0x0000B980:byte_B980
  FFF18AB5  F13501            bset    #5, 1[r3].b
  FFF18AB8  F054              bset    #4, [r5].b
  FFF18ABA  F13301            bset    #3, 1[r3].b
  FFF18ABD  2E2F              bra.b   loc_FFF18AEC  ; XREF OUT: 0xFFF18AEC:loc_FFF18AEC
loc_FFF18ABF:
  ; XREF IN: 0xFFF18A9E(Code_Near_Jump)
  FFF18ABF  6104              cmp     #0, r4
  FFF18AC1  FCDB20            sceq.l  r2
  FFF18AC4  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF18ACA  7C02              btst    #0, r2
  FFF18ACC  FCF14202          bmgeu   #4, 2[r4].b
  FFF18AD0  F14B02            bclr    #3, 2[r4].b
  FFF18AD3  F14D02            bclr    #5, 2[r4].b
  FFF18AD6  FB4280B90000      mov.l   #byte_B980, r4  ; XREF OUT: 0x0000B980:byte_B980
  FFF18ADC  6105              cmp     #0, r5
  FFF18ADE  FCDB50            sceq.l  r5
  FFF18AE1  7C05              btst    #0, r5
  FFF18AE3  FCF53201          bmgeu   #5, 1[r3].b
  FFF18AE7  F044              bset    #4, [r4].b
  FFF18AE9  F13B01            bclr    #3, 1[r3].b
loc_FFF18AEC:
  ; XREF IN: 0xFFF18ABD(Code_Near_Jump)
  FFF18AEC  F13A01            bclr    #2, 1[r3].b
  FFF18AEF  6601              mov.l   #0, r1
  FFF18AF1  04B4D801          bra.a   sub_FFF363A5  ; XREF OUT: 0xFFF363A5:sub_FFF363A5
