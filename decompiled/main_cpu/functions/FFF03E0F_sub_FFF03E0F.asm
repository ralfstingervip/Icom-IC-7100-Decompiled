; ============================================================================
; Function: sub_FFF03E0F
; Address:  0xFFF03E0F - 0xFFF03E2D (size=30 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF356AF (sub_FFF356AF) [Code_Near_Call]
;   -> 0xFFF047FC (sub_FFF047FC) [Code_Near_Jump]
; ============================================================================

sub_FFF03E0F:
  ; XREF IN: 0xFFF7CFDC(Data_Offset)
  FFF03E0F  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF03E15  B8C5              movu.w  4[r4], r5
  FFF03E17  755512            cmp     #12h, r5
  FFF03E1A  210E              bne.b   loc_FFF03E28  ; XREF OUT: 0xFFF03E28:loc_FFF03E28
  FFF03E1C  05931803          bsr.a   sub_FFF356AF  ; XREF OUT: 0xFFF356AF:sub_FFF356AF
  FFF03E20  FB5255D40000      mov.l   #byte_D455, r5  ; XREF OUT: 0x0000D455:byte_D455
  FFF03E26  92D1              mov.w   r1, 14h[r5]
loc_FFF03E28:
  ; XREF IN: 0xFFF03E1A(Code_Near_Jump)
  FFF03E28  6611              mov.l   #1, r1
  FFF03E2A  38D209            bra.w   sub_FFF047FC  ; XREF OUT: 0xFFF047FC:sub_FFF047FC
