; ============================================================================
; Function: sub_FFF03F0E
; Address:  0xFFF03F0E - 0xFFF03F52 (size=68 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF038F8 (sub_FFF038F8) [Code_Near_Call]
;   -> 0xFFF047FC (sub_FFF047FC) [Code_Near_Jump]
; ============================================================================

sub_FFF03F0E:
  ; XREF IN: 0xFFF7CFCC(Data_Offset)
  FFF03F0E  7EA6              push.l  r6
  FFF03F10  FB52102C0000      mov.l   #byte_2C10, r5  ; XREF OUT: 0x00002C10:byte_2C10
  FFF03F16  B8D3              movu.w  4[r5], r3
  FFF03F18  6621              mov.l   #2, r1
  FFF03F1A  75531A            cmp     #1Ah, r3
  FFF03F1D  210C              bne.b   loc_FFF03F29  ; XREF OUT: 0xFFF03F29:loc_FFF03F29
  FFF03F1F  FB426BD40000      mov.l   #byte_D46B, r4  ; XREF OUT: 0x0000D46B:byte_D46B
  FFF03F25  5845              movu.b  [r4], r5
  FFF03F27  2E11              bra.b   loc_FFF03F38  ; XREF OUT: 0xFFF03F38:loc_FFF03F38
loc_FFF03F29:
  ; XREF IN: 0xFFF03F1D(Code_Near_Jump)
  FFF03F29  FB426BD40000      mov.l   #byte_D46B, r4  ; XREF OUT: 0x0000D46B:byte_D46B
  FFF03F2F  755322            cmp     #22h, r3 ; '"'
  FFF03F32  1C                bne.s   loc_FFF03F36  ; XREF OUT: 0xFFF03F36:loc_FFF03F36
  FFF03F33  B04D              movu.b  1[r4], r5
  FFF03F35  0B                bra.s   loc_FFF03F38  ; XREF OUT: 0xFFF03F38:loc_FFF03F38
loc_FFF03F36:
  ; XREF IN: 0xFFF03F32(Code_Near_Jump)
  FFF03F36  B0C5              movu.b  2[r4], r5
loc_FFF03F38:
  ; XREF IN: 0xFFF03F27(Code_Near_Jump), 0xFFF03F35(Code_Near_Jump)
  FFF03F38  FB42BCD50000      mov.l   #byte_D5BC, r4  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF03F3E  5846              movu.b  [r4], r6
  FFF03F40  4756              cmp     r5, r6
  FFF03F42  2B0B              ble.b   loc_FFF03F4D  ; XREF OUT: 0xFFF03F4D:loc_FFF03F4D
  FFF03F44  EF31              mov.l   r3, r1
  FFF03F46  39B2F9            bsr.w   sub_FFF038F8  ; XREF OUT: 0xFFF038F8:sub_FFF038F8
  FFF03F49  C316              mov.b   r6, [r1]
  FFF03F4B  6611              mov.l   #1, r1
loc_FFF03F4D:
  ; XREF IN: 0xFFF03F42(Code_Near_Jump)
  FFF03F4D  7EB6              pop     r6
  FFF03F4F  38AD08            bra.w   sub_FFF047FC  ; XREF OUT: 0xFFF047FC:sub_FFF047FC
