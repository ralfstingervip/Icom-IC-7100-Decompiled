; ============================================================================
; Function: sub_FFF228EB
; Address:  0xFFF228EB - 0xFFF229A8 (size=189 bytes, chunks=1)
; Callees (10):
;   -> 0xFFF22B57 (sub_FFF22B57) [Code_Near_Call]
;   -> 0xFFF1AA5B (sub_FFF1AA5B) [Code_Near_Call]
;   -> 0xFFF1A96B (sub_FFF1A96B) [Code_Near_Call]
;   -> 0xFFF3EC46 (sub_FFF3EC46) [Code_Near_Call]
;   -> 0xFFF3EBF0 (sub_FFF3EBF0) [Code_Near_Call]
;   -> 0xFFF229AE (sub_FFF229AE) [Code_Near_Call]
;   -> 0xFFF22661 (sub_FFF22661) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF226EA (sub_FFF226EA) [Code_Near_Call]
;   -> 0xFFF229E6 (sub_FFF229E6) [Code_Near_Call]
; ============================================================================

sub_FFF228EB:
  ; XREF IN: 0xFFF7F8F4(Data_Offset)
  FFF228EB  7EA6              push.l  r6
  FFF228ED  6040              sub     #4, sp
  FFF228EF  FB4203D60000      mov.l   #byte_D603, r4  ; XREF OUT: 0x0000D603:byte_D603
  FFF228F5  B2C5              movu.b  0Ah[r4], r5
  FFF228F7  6105              cmp     #0, r5
  FFF228F9  3A8900            beq.w   loc_FFF22982  ; XREF OUT: 0xFFF22982:loc_FFF22982
  FFF228FC  6145              cmp     #4, r5
  FFF228FE  2B05              ble.b   loc_FFF22903  ; XREF OUT: 0xFFF22903:loc_FFF22903
  FFF22900  388200            bra.w   loc_FFF22982  ; XREF OUT: 0xFFF22982:loc_FFF22982
loc_FFF22903:
  ; XREF IN: 0xFFF228FE(Code_Near_Jump)
  FFF22903  FB1207D60000      mov.l   #byte_D607, r1  ; XREF OUT: 0x0000D607:byte_D607
  FFF22909  394E02            bsr.w   sub_FFF22B57  ; XREF OUT: 0xFFF22B57:sub_FFF22B57
  FFF2290C  FB2208D60000      mov.l   #byte_D608, r2  ; XREF OUT: 0x0000D608:byte_D608
  FFF22912  EF01              mov.l   sp, r1
  FFF22914  6623              mov.l   #2, r3
  FFF22916  054581FF          bsr.a   sub_FFF1AA5B  ; XREF OUT: 0xFFF1AA5B:sub_FFF1AA5B
  FFF2291A  EF01              mov.l   sp, r1
  FFF2291C  054F80FF          bsr.a   sub_FFF1A96B  ; XREF OUT: 0xFFF1A96B:sub_FFF1A96B
  FFF22920  EF16              mov.l   r1, r6
  FFF22922  DF11              mov.w   r1, r1
  FFF22924  76010F27          cmp     #270Fh, r1
  FFF22928  2A5A              bgt.b   loc_FFF22982  ; XREF OUT: 0xFFF22982:loc_FFF22982
  FFF2292A  FB5203D60000      mov.l   #byte_D603, r5  ; XREF OUT: 0x0000D603:byte_D603
  FFF22930  F5550B            btst    #5, 0Bh[r5].b
  FFF22933  15                beq.s   loc_FFF22938  ; XREF OUT: 0xFFF22938:loc_FFF22938
  FFF22934  DF66              mov.w   r6, r6
  FFF22936  7E16              neg     r6
loc_FFF22938:
  ; XREF IN: 0xFFF22933(Code_Near_Jump)
  FFF22938  6611              mov.l   #1, r1
  FFF2293A  050CC301          bsr.a   sub_FFF3EC46  ; XREF OUT: 0xFFF3EC46:sub_FFF3EC46
  FFF2293E  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF22944  F456              btst    #6, [r5].b
  FFF22946  203C              beq.b   loc_FFF22982  ; XREF OUT: 0xFFF22982:loc_FFF22982
  FFF22948  FB42AED50000      mov.l   #byte_D5AE, r4  ; XREF OUT: 0x0000D5AE:byte_D5AE
  FFF2294E  F84401            mov.b   #1, [r4]
  FFF22951  059FC201          bsr.a   sub_FFF3EBF0  ; XREF OUT: 0xFFF3EBF0:sub_FFF3EBF0
  FFF22955  DF61              mov.w   r6, r1
  FFF22957  395700            bsr.w   sub_FFF229AE  ; XREF OUT: 0xFFF229AE:sub_FFF229AE
  FFF2295A  3907FD            bsr.w   sub_FFF22661  ; XREF OUT: 0xFFF22661:sub_FFF22661
  FFF2295D  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF22963  5845              movu.b  [r4], r5
  FFF22965  755530            cmp     #30h, r5 ; '0'
  FFF22968  2113              bne.b   loc_FFF2297B  ; XREF OUT: 0xFFF2297B:loc_FFF2297B
  FFF2296A  FB22A829F2FF      mov.l   #sub_FFF229A8, r2  ; XREF OUT: 0xFFF229A8:sub_FFF229A8
  FFF22970  6624              mov.l   #2, r4
  FFF22972  754325            mov.l   #25h, r3 ; '%'
  FFF22975  EF21              mov.l   r2, r1
  FFF22977  39D9C2            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF2297A  0C                bra.s   loc_FFF2297E  ; XREF OUT: 0xFFF2297E:loc_FFF2297E
loc_FFF2297B:
  ; XREF IN: 0xFFF22968(Code_Near_Jump)
  FFF2297B  396FFD            bsr.w   sub_FFF226EA  ; XREF OUT: 0xFFF226EA:sub_FFF226EA
loc_FFF2297E:
  ; XREF IN: 0xFFF2297A(Code_Near_Jump)
  FFF2297E  6646              mov.l   #4, r6
  FFF22980  2E23              bra.b   loc_FFF229A3  ; XREF OUT: 0xFFF229A3:loc_FFF229A3
loc_FFF22982:
  ; XREF IN: 0xFFF228F9(Code_Near_Jump), 0xFFF22900(Code_Near_Jump), 0xFFF22928(Code_Near_Jump), 0xFFF22946(Code_Near_Jump)
  FFF22982  396400            bsr.w   sub_FFF229E6  ; XREF OUT: 0xFFF229E6:sub_FFF229E6
  FFF22985  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF2298B  5845              movu.b  [r4], r5
  FFF2298D  EF16              mov.l   r1, r6
  FFF2298F  755530            cmp     #30h, r5 ; '0'
  FFF22992  2111              bne.b   loc_FFF229A3  ; XREF OUT: 0xFFF229A3:loc_FFF229A3
  FFF22994  6602              mov.l   #0, r2
  FFF22996  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF2299C  6614              mov.l   #1, r4
  FFF2299E  EF23              mov.l   r2, r3
  FFF229A0  39B0C2            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF229A3:
  ; XREF IN: 0xFFF22980(Code_Near_Jump), 0xFFF22992(Code_Near_Jump)
  FFF229A3  EF61              mov.l   r6, r1
  FFF229A5  3F6602            rtsd    #8, r6-r6
