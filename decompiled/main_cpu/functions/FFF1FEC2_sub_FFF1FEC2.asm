; ============================================================================
; Function: sub_FFF1FEC2
; Address:  0xFFF1FEC2 - 0xFFF1FEEF (size=45 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF1FEC2:
  ; XREF IN: 0xFFF7F7E4(Data_Offset)
  FFF1FEC2  7EA6              push.l  r6
  FFF1FEC4  FB4288AF0000      mov.l   #byte_AF88, r4  ; XREF OUT: 0x0000AF88:byte_AF88
  FFF1FECA  5845              movu.b  [r4], r5
  FFF1FECC  6105              cmp     #0, r5
  FFF1FECE  12                beq.s   loc_FFF1FED8  ; XREF OUT: 0xFFF1FED8:loc_FFF1FED8
  FFF1FECF  6646              mov.l   #4, r6
  FFF1FED1  FB22EFFEF1FF      mov.l   #sub_FFF1FEEF, r2  ; XREF OUT: 0xFFF1FEEF:sub_FFF1FEEF
  FFF1FED7  09                bra.s   loc_FFF1FEE0  ; XREF OUT: 0xFFF1FEE0:loc_FFF1FEE0
loc_FFF1FED8:
  ; XREF IN: 0xFFF1FECE(Code_Near_Jump)
  FFF1FED8  6616              mov.l   #1, r6
  FFF1FEDA  FB2203FFF1FF      mov.l   #sub_FFF1FF03, r2  ; XREF OUT: 0xFFF1FF03:sub_FFF1FF03
loc_FFF1FEE0:
  ; XREF IN: 0xFFF1FED7(Code_Near_Jump)
  FFF1FEE0  6604              mov.l   #0, r4
  FFF1FEE2  754325            mov.l   #25h, r3 ; '%'
  FFF1FEE5  EF21              mov.l   r2, r1
  FFF1FEE7  3969ED            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1FEEA  EF61              mov.l   r6, r1
  FFF1FEEC  3F6601            rtsd    #4, r6-r6
