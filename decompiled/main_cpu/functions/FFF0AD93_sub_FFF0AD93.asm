; ============================================================================
; Function: sub_FFF0AD93
; Address:  0xFFF0AD93 - 0xFFF0ADF0 (size=93 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF2B06D (sub_FFF2B06D) [Code_Near_Call]
; ============================================================================

sub_FFF0AD93:
  ; XREF IN: 0xFFF7D708(Data_Offset)
  FFF0AD93  7EA6              push.l  r6
  FFF0AD95  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF0AD9B  5A45B105          movu.b  5B1h[r4], r5
  FFF0AD9F  EF16              mov.l   r1, r6
  FFF0ADA1  6105              cmp     #0, r5
  FFF0ADA3  212D              bne.b   loc_FFF0ADD0  ; XREF OUT: 0xFFF0ADD0:loc_FFF0ADD0
  FFF0ADA5  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF0ADAB  F5574A            btst    #7, 4Ah[r5].b
  FFF0ADAE  2112              bne.b   loc_FFF0ADC0  ; XREF OUT: 0xFFF0ADC0:loc_FFF0ADC0
  FFF0ADB0  F5564A            btst    #6, 4Ah[r5].b
  FFF0ADB3  200D              beq.b   loc_FFF0ADC0  ; XREF OUT: 0xFFF0ADC0:loc_FFF0ADC0
  FFF0ADB5  59514B            movu.b  4Bh[r5], r1
  FFF0ADB8  05B50202          bsr.a   sub_FFF2B06D  ; XREF OUT: 0xFFF2B06D:sub_FFF2B06D
  FFF0ADBC  6101              cmp     #0, r1
  FFF0ADBE  2012              beq.b   loc_FFF0ADD0  ; XREF OUT: 0xFFF0ADD0:loc_FFF0ADD0
loc_FFF0ADC0:
  ; XREF IN: 0xFFF0ADAE(Code_Near_Jump), 0xFFF0ADB3(Code_Near_Jump)
  FFF0ADC0  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF0ADC6  F456              btst    #6, [r5].b
  FFF0ADC8  FCDB52            scgeu.l r5
  FFF0ADCB  15                beq.s   loc_FFF0ADD0  ; XREF OUT: 0xFFF0ADD0:loc_FFF0ADD0
  FFF0ADCC  C365              mov.b   r5, [r6]
  FFF0ADCE  2E1C              bra.b   loc_FFF0ADEA  ; XREF OUT: 0xFFF0ADEA:loc_FFF0ADEA
loc_FFF0ADD0:
  ; XREF IN: 0xFFF0ADA3(Code_Near_Jump), 0xFFF0ADBE(Code_Near_Jump), 0xFFF0ADCB(Code_Near_Jump)
  FFF0ADD0  FB52C1D50000      mov.l   #byte_D5C1, r5  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF0ADD6  B15C              movu.b  5[r5], r4
  FFF0ADD8  FDDD45            shll    #1Dh, r4, r5
  FFF0ADDB  69E5              shlr    #1Eh, r5
  FFF0ADDD  FD74C406          tst     #6, r4
  FFF0ADE1  15                beq.s   loc_FFF0ADE6  ; XREF OUT: 0xFFF0ADE6:loc_FFF0ADE6
  FFF0ADE2  715410            add     #10h, r5, r4
  FFF0ADE5  0B                bra.s   loc_FFF0ADE8  ; XREF OUT: 0xFFF0ADE8:loc_FFF0ADE8
loc_FFF0ADE6:
  ; XREF IN: 0xFFF0ADE1(Code_Near_Jump)
  FFF0ADE6  EF54              mov.l   r5, r4
loc_FFF0ADE8:
  ; XREF IN: 0xFFF0ADE5(Code_Near_Jump)
  FFF0ADE8  C364              mov.b   r4, [r6]
loc_FFF0ADEA:
  ; XREF IN: 0xFFF0ADCE(Code_Near_Jump)
  FFF0ADEA  716101            add     #1, r6, r1
  FFF0ADED  3F6601            rtsd    #4, r6-r6
