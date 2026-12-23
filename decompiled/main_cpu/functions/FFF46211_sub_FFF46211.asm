; ============================================================================
; Function: sub_FFF46211
; Address:  0xFFF46211 - 0xFFF4627D (size=108 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF479B5 (sub_FFF470BC) [Code_Near_Call]
; ============================================================================

sub_FFF46211:
  ; XREF IN: 0xFFF479B5(Code_Near_Call)
  FFF46211  6E6A              pushm   r6-r10
  FFF46213  FBF2B8DC0000      mov.l   #byte_DCB8, r15  ; XREF OUT: 0x0000DCB8:byte_DCB8
  FFF46219  EF37              mov.l   r3, r7
  FFF4621B  EF29              mov.l   r2, r9
  FFF4621D  EF18              mov.l   r1, r8
  FFF4621F  F4F7              btst    #7, [r15].b
  FFF46221  2159              bne.b   loc_FFF4627A  ; XREF OUT: 0xFFF4627A:loc_FFF4627A
  FFF46223  FBA2FADC0000      mov.l   #byte_DCFA, r10  ; XREF OUT: 0x0000DCFA:byte_DCFA
  FFF46229  EFA1              mov.l   r10, r1
  FFF4622B  6663              mov.l   #6, r3
  FFF4622D  754266            mov.l   #66h, r2 ; 'f'
  FFF46230  6606              mov.l   #0, r6
  FFF46232  7F88              sstr.b
  FFF46234  71A201            add     #1, r10, r2
  FFF46237  5C74              movu.w  [r7], r4
loc_FFF46239:
  ; XREF IN: 0xFFF4625E(Code_Near_Jump)
  FFF46239  4B84              add     r8, r4
  FFF4623B  5845              movu.b  [r4], r5
  FFF4623D  FE0625            mov.b   r5, [r6, r2]
  FFF46240  5C75              movu.w  [r7], r5
  FFF46242  6216              add     #1, r6
  FFF46244  6215              add     #1, r5
  FFF46246  D375              mov.w   r5, [r7]
  FFF46248  5F55              movu.w  r5, r5
  FFF4624A  76054C01          cmp     #14Ch, r5
  FFF4624E  2505              bleu.b  loc_FFF46253  ; XREF OUT: 0xFFF46253:loc_FFF46253
  FFF46250  F87500            mov.w   #0, [r7]
loc_FFF46253:
  ; XREF IN: 0xFFF4624E(Code_Near_Jump)
  FFF46253  5B66              movu.b  r6, r6
  FFF46255  6156              cmp     #5, r6
  FFF46257  2209              bgeu.b  loc_FFF46260  ; XREF OUT: 0xFFF46260:loc_FFF46260
  FFF46259  5C74              movu.w  [r7], r4
  FFF4625B  06C494            cmp     [r9].uw, r4
  FFF4625E  21DB              bne.b   loc_FFF46239  ; XREF OUT: 0xFFF46239:loc_FFF46239
loc_FFF46260:
  ; XREF IN: 0xFFF46257(Code_Near_Jump)
  FFF46260  FB52E0E90000      mov.l   #byte_E9E0, r5  ; XREF OUT: 0x0000E9E0:byte_E9E0
  FFF46266  F453              btst    #3, [r5].b
  FFF46268  15                beq.s   loc_FFF4626D  ; XREF OUT: 0xFFF4626D:loc_FFF4626D
  FFF46269  716520            add     #20h, r6, r5 ; ' '
  FFF4626C  0C                bra.s   loc_FFF46270  ; XREF OUT: 0xFFF46270:loc_FFF46270
loc_FFF4626D:
  ; XREF IN: 0xFFF46268(Code_Near_Jump)
  FFF4626D  716530            add     #30h, r6, r5 ; '0'
loc_FFF46270:
  ; XREF IN: 0xFFF4626C(Code_Near_Jump)
  FFF46270  FBF2B8DC0000      mov.l   #byte_DCB8, r15  ; XREF OUT: 0x0000DCB8:byte_DCB8
  FFF46276  F0F7              bset    #7, [r15].b
  FFF46278  C3A5              mov.b   r5, [r10]
loc_FFF4627A:
  ; XREF IN: 0xFFF46221(Code_Near_Jump)
  FFF4627A  3F6A05            rtsd    #14h, r6-r10
