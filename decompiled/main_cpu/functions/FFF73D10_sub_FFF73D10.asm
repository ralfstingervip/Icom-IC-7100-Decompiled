; ============================================================================
; Function: sub_FFF73D10
; Address:  0xFFF73D10 - 0xFFF73D6D (size=93 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF74F16 (sub_FFF74EB4) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7A5BE (sub_FFF7A5BE) [Code_Near_Call]
; ============================================================================

sub_FFF73D10:
  ; XREF IN: 0xFFF74F16(Code_Near_Call)
  FFF73D10  6E68              pushm   r6-r8
  FFF73D12  6608              mov.l   #0, r8
  FFF73D14  EF86              mov.l   r8, r6
  FFF73D16  EF17              mov.l   r1, r7
  FFF73D18  2E39              bra.b   loc_FFF73D51  ; XREF OUT: 0xFFF73D51:loc_FFF73D51
loc_FFF73D1A:
  ; XREF IN: 0xFFF73D55(Code_Near_Jump)
  FFF73D1A  EF71              mov.l   r7, r1
  FFF73D1C  05A26800          bsr.a   sub_FFF7A5BE  ; XREF OUT: 0xFFF7A5BE:sub_FFF7A5BE
  FFF73D20  6111              cmp     #1, r1
  FFF73D22  2125              bne.b   loc_FFF73D47  ; XREF OUT: 0xFFF73D47:loc_FFF73D47
  FFF73D24  5875              movu.b  [r7], r5
  FFF73D26  755580            cmp     #-80h, r5
  FFF73D29  280F              bge.b   loc_FFF73D38  ; XREF OUT: 0xFFF73D38:loc_FFF73D38
  FFF73D2B  FB32D72B0100      mov.l   #byte_12BD7, r3  ; XREF OUT: 0x00012BD7:byte_12BD7
  FFF73D31  FEC534            movu.b  [r5, r3], r4
  FFF73D34  7C14              btst    #1, r4
  FFF73D36  2030              beq.b   loc_FFF73D66  ; XREF OUT: 0xFFF73D66:loc_FFF73D66
loc_FFF73D38:
  ; XREF IN: 0xFFF73D29(Code_Near_Jump)
  FFF73D38  755520            cmp     #20h, r5 ; ' '
  FFF73D3B  16                beq.s   loc_FFF73D41  ; XREF OUT: 0xFFF73D41:loc_FFF73D41
  FFF73D3C  75552E            cmp     #2Eh, r5 ; '.'
  FFF73D3F  210C              bne.b   loc_FFF73D4B  ; XREF OUT: 0xFFF73D4B:loc_FFF73D4B
loc_FFF73D41:
  ; XREF IN: 0xFFF73D3B(Code_Near_Jump)
  FFF73D41  6106              cmp     #0, r6
  FFF73D43  1A                bne.s   loc_FFF73D4D  ; XREF OUT: 0xFFF73D4D:loc_FFF73D4D
  FFF73D44  EF76              mov.l   r7, r6
  FFF73D46  0F                bra.s   loc_FFF73D4D  ; XREF OUT: 0xFFF73D4D:loc_FFF73D4D
loc_FFF73D47:
  ; XREF IN: 0xFFF73D22(Code_Near_Jump)
  FFF73D47  6111              cmp     #1, r1
  FFF73D49  2B1D              ble.b   loc_FFF73D66  ; XREF OUT: 0xFFF73D66:loc_FFF73D66
loc_FFF73D4B:
  ; XREF IN: 0xFFF73D3F(Code_Near_Jump)
  FFF73D4B  6606              mov.l   #0, r6
loc_FFF73D4D:
  ; XREF IN: 0xFFF73D43(Code_Near_Jump), 0xFFF73D46(Code_Near_Jump)
  FFF73D4D  4B17              add     r1, r7
  FFF73D4F  6218              add     #1, r8
loc_FFF73D51:
  ; XREF IN: 0xFFF73D18(Code_Near_Jump)
  FFF73D51  5875              movu.b  [r7], r5
  FFF73D53  6105              cmp     #0, r5
  FFF73D55  21C5              bne.b   loc_FFF73D1A  ; XREF OUT: 0xFFF73D1A:loc_FFF73D1A
  FFF73D57  6106              cmp     #0, r6
  FFF73D59  10                beq.s   loc_FFF73D61  ; XREF OUT: 0xFFF73D61:loc_FFF73D61
  FFF73D5A  4367              sub     r6, r7
  FFF73D5C  4378              sub     r7, r8
  FFF73D5E  F86400            mov.b   #0, [r6]
loc_FFF73D61:
  ; XREF IN: 0xFFF73D59(Code_Near_Jump)
  FFF73D61  EF81              mov.l   r8, r1
  FFF73D63  6108              cmp     #0, r8
  FFF73D65  1D                bne.s   loc_FFF73D6A  ; XREF OUT: 0xFFF73D6A:loc_FFF73D6A
loc_FFF73D66:
  ; XREF IN: 0xFFF73D36(Code_Near_Jump), 0xFFF73D49(Code_Near_Jump)
  FFF73D66  FB1AEEB9          mov.l   #-4612h, r1
loc_FFF73D6A:
  ; XREF IN: 0xFFF73D65(Code_Near_Jump)
  FFF73D6A  3F6803            rtsd    #0Ch, r6-r8
