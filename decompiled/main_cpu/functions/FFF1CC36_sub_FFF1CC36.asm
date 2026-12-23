; ============================================================================
; Function: sub_FFF1CC36
; Address:  0xFFF1CC36 - 0xFFF1CD23 (size=237 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1CED4 (sub_FFF1CD23) [Code_Near_Call]
; Callees (21):
;   -> 0xFFF6586A (sub_FFF6586A) [Code_Near_Call]
;   -> 0xFFF66283 (sub_FFF66283) [Code_Near_Call]
;   -> 0xFFF6BC1D (sub_FFF6BC1D) [Code_Near_Call]
;   -> 0xFFF661B5 (sub_FFF661B5) [Code_Near_Call]
;   -> 0xFFF6F249 (sub_FFF6F249) [Code_Near_Call]
;   -> 0xFFF6F253 (sub_FFF6F253) [Code_Near_Call]
;   -> 0xFFF6D9C0 (sub_FFF6D9C0) [Code_Near_Call]
;   -> 0xFFF6F28E (sub_FFF6F28E) [Code_Near_Call]
;   -> 0xFFF6D9FB (sub_FFF6D9FB) [Code_Near_Call]
;   -> 0xFFF6FE0C (sub_FFF6FE0C) [Code_Near_Call]
;   -> 0xFFF661CF (sub_FFF661CF) [Code_Near_Call]
;   -> 0xFFF35CBE (sub_FFF35CBE) [Code_Near_Call]
;   -> 0xFFF64B25 (sub_FFF64B25) [Code_Near_Call]
;   -> 0xFFF35CF3 (sub_FFF35CF3) [Code_Near_Call]
;   -> 0xFFF6B387 (sub_FFF6B387) [Code_Near_Call]
;   -> 0xFFF5E27D (sub_FFF5E27D) [Code_Near_Call]
;   -> 0xFFF5E079 (sub_FFF5E079) [Code_Near_Call]
;   -> 0xFFF430F9 (sub_FFF430F9) [Code_Near_Call]
;   -> 0xFFF64DFE (sub_FFF64DFE) [Code_Near_Call]
;   -> 0xFFF6A2BA (sub_FFF6A2BA) [Code_Near_Call]
;   -> 0xFFF0C94B (sub_FFF0C94B) [Code_Near_Call]
; ============================================================================

sub_FFF1CC36:
  ; XREF IN: 0xFFF1CED4(Code_Near_Call)
  FFF1CC36  7EA6              push.l  r6
  FFF1CC38  6040              sub     #4, sp
  FFF1CC3A  FB62E7DA0000      mov.l   #byte_DAE7, r6  ; XREF OUT: 0x0000DAE7:byte_DAE7
  FFF1CC40  FB32E6DA0000      mov.l   #byte_DAE6, r3  ; XREF OUT: 0x0000DAE6:byte_DAE6
  FFF1CC46  F86400            mov.b   #0, [r6]
  FFF1CC49  F83401            mov.b   #1, [r3]
  FFF1CC4C  051E8C04          bsr.a   sub_FFF6586A  ; XREF OUT: 0xFFF6586A:sub_FFF6586A
  FFF1CC50  6602              mov.l   #0, r2
  FFF1CC52  EF21              mov.l   r2, r1
  FFF1CC54  052F9604          bsr.a   sub_FFF66283  ; XREF OUT: 0xFFF66283:sub_FFF66283
  FFF1CC58  05C5EF04          bsr.a   sub_FFF6BC1D  ; XREF OUT: 0xFFF6BC1D:sub_FFF6BC1D
  FFF1CC5C  05599504          bsr.a   sub_FFF661B5  ; XREF OUT: 0xFFF661B5:sub_FFF661B5
  FFF1CC60  05E92505          bsr.a   sub_FFF6F249  ; XREF OUT: 0xFFF6F249:sub_FFF6F249
  FFF1CC64  6601              mov.l   #0, r1
  FFF1CC66  05ED2505          bsr.a   sub_FFF6F253  ; XREF OUT: 0xFFF6F253:sub_FFF6F253
  FFF1CC6A  6601              mov.l   #0, r1
  FFF1CC6C  05540D05          bsr.a   sub_FFF6D9C0  ; XREF OUT: 0xFFF6D9C0:sub_FFF6D9C0
  FFF1CC70  051E2605          bsr.a   sub_FFF6F28E  ; XREF OUT: 0xFFF6F28E:sub_FFF6F28E
  FFF1CC74  05870D05          bsr.a   sub_FFF6D9FB  ; XREF OUT: 0xFFF6D9FB:sub_FFF6D9FB
  FFF1CC78  05943105          bsr.a   sub_FFF6FE0C  ; XREF OUT: 0xFFF6FE0C:sub_FFF6FE0C
loc_FFF1CC7C:
  ; XREF IN: 0xFFF1CD14(Code_Near_Jump)
  FFF1CC7C  05539504          bsr.a   sub_FFF661CF  ; XREF OUT: 0xFFF661CF:sub_FFF661CF
  FFF1CC80  6101              cmp     #0, r1
  FFF1CC82  3A8200            beq.w   loc_FFF1CD04  ; XREF OUT: 0xFFF1CD04:loc_FFF1CD04
  FFF1CC85  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF1CC8B  5845              movu.b  [r4], r5
  FFF1CC8D  6105              cmp     #0, r5
  FFF1CC8F  15                beq.s   loc_FFF1CC94  ; XREF OUT: 0xFFF1CC94:loc_FFF1CC94
  FFF1CC90  61F5              cmp     #0Fh, r5
  FFF1CC92  2172              bne.b   loc_FFF1CD04  ; XREF OUT: 0xFFF1CD04:loc_FFF1CD04
loc_FFF1CC94:
  ; XREF IN: 0xFFF1CC8F(Code_Near_Jump)
  FFF1CC94  66B1              mov.l   #0Bh, r1
  FFF1CC96  05289001          bsr.a   sub_FFF35CBE  ; XREF OUT: 0xFFF35CBE:sub_FFF35CBE
  FFF1CC9A  6101              cmp     #0, r1
  FFF1CC9C  2068              beq.b   loc_FFF1CD04  ; XREF OUT: 0xFFF1CD04:loc_FFF1CD04
  FFF1CC9E  09                bra.s   loc_FFF1CCA7  ; XREF OUT: 0xFFF1CCA7:loc_FFF1CCA7
loc_FFF1CC9F:
  ; XREF IN: 0xFFF1CCAD(Code_Near_Jump)
  FFF1CC9F  05867E04          bsr.a   sub_FFF64B25  ; XREF OUT: 0xFFF64B25:sub_FFF64B25
  FFF1CCA3  05509001          bsr.a   sub_FFF35CF3  ; XREF OUT: 0xFFF35CF3:sub_FFF35CF3
loc_FFF1CCA7:
  ; XREF IN: 0xFFF1CC9E(Code_Near_Jump)
  FFF1CCA7  05E0E604          bsr.a   sub_FFF6B387  ; XREF OUT: 0xFFF6B387:sub_FFF6B387
  FFF1CCAB  6111              cmp     #1, r1
  FFF1CCAD  20F2              beq.b   loc_FFF1CC9F  ; XREF OUT: 0xFFF1CC9F:loc_FFF1CC9F
  FFF1CCAF  FB42A4170000      mov.l   #byte_17A4, r4  ; XREF OUT: 0x000017A4:byte_17A4
  FFF1CCB5  EC45              mov.l   [r4], r5
  FFF1CCB7  6115              cmp     #1, r5
  FFF1CCB9  2126              bne.b   loc_FFF1CCDF  ; XREF OUT: 0xFFF1CCDF:loc_FFF1CCDF
  FFF1CCBB  5865              movu.b  [r6], r5
  FFF1CCBD  6105              cmp     #0, r5
  FFF1CCBF  2120              bne.b   loc_FFF1CCDF  ; XREF OUT: 0xFFF1CCDF:loc_FFF1CCDF
loc_FFF1CCC1:
  ; XREF IN: 0xFFF1CCC9(Code_Near_Jump)
  FFF1CCC1  EF01              mov.l   sp, r1
  FFF1CCC3  05BA1504          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF1CCC7  6101              cmp     #0, r1
  FFF1CCC9  21F8              bne.b   loc_FFF1CCC1  ; XREF OUT: 0xFFF1CCC1:loc_FFF1CCC1
  FFF1CCCB  05AE1304          bsr.a   sub_FFF5E079  ; XREF OUT: 0xFFF5E079:sub_FFF5E079
  FFF1CCCF  0D                bra.s   loc_FFF1CCD4  ; XREF OUT: 0xFFF1CCD4:loc_FFF1CCD4
loc_FFF1CCD0:
  ; XREF IN: 0xFFF1CCDD(Code_Near_Jump)
  FFF1CCD0  05296402          bsr.a   sub_FFF430F9  ; XREF OUT: 0xFFF430F9:sub_FFF430F9
loc_FFF1CCD4:
  ; XREF IN: 0xFFF1CCCF(Code_Near_Jump)
  FFF1CCD4  EF01              mov.l   sp, r1
  FFF1CCD6  05A71504          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF1CCDA  755116            cmp     #16h, r1
  FFF1CCDD  20F3              beq.b   loc_FFF1CCD0  ; XREF OUT: 0xFFF1CCD0:loc_FFF1CCD0
loc_FFF1CCDF:
  ; XREF IN: 0xFFF1CCB9(Code_Near_Jump), 0xFFF1CCBF(Code_Near_Jump)
  FFF1CCDF  6605              mov.l   #0, r5
  FFF1CCE1  FB32E6DA0000      mov.l   #byte_DAE6, r3  ; XREF OUT: 0x0000DAE6:byte_DAE6
  FFF1CCE7  FB42E8DA0000      mov.l   #byte_DAE8, r4  ; XREF OUT: 0x0000DAE8:byte_DAE8
  FFF1CCED  C335              mov.b   r5, [r3]
  FFF1CCEF  C365              mov.b   r5, [r6]
  FFF1CCF1  F84401            mov.b   #1, [r4]
loc_FFF1CCF4:
  ; XREF IN: 0xFFF1CD02(Code_Near_Jump)
  FFF1CCF4  6651              mov.l   #5, r1
  FFF1CCF6  05C88F01          bsr.a   sub_FFF35CBE  ; XREF OUT: 0xFFF35CBE:sub_FFF35CBE
  FFF1CCFA  6101              cmp     #0, r1
  FFF1CCFC  211B              bne.b   loc_FFF1CD17  ; XREF OUT: 0xFFF1CD17:loc_FFF1CD17
  FFF1CCFE  05FB6302          bsr.a   sub_FFF430F9  ; XREF OUT: 0xFFF430F9:sub_FFF430F9
  FFF1CD02  2EF2              bra.b   loc_FFF1CCF4  ; XREF OUT: 0xFFF1CCF4:loc_FFF1CCF4
loc_FFF1CD04:
  ; XREF IN: 0xFFF1CC82(Code_Near_Jump), 0xFFF1CC92(Code_Near_Jump), 0xFFF1CC9C(Code_Near_Jump)
  FFF1CD04  05EF8F01          bsr.a   sub_FFF35CF3  ; XREF OUT: 0xFFF35CF3:sub_FFF35CF3
  FFF1CD08  05F68004          bsr.a   sub_FFF64DFE  ; XREF OUT: 0xFFF64DFE:sub_FFF64DFE
  FFF1CD0C  05AED504          bsr.a   sub_FFF6A2BA  ; XREF OUT: 0xFFF6A2BA:sub_FFF6A2BA
  FFF1CD10  053BFCFE          bsr.a   sub_FFF0C94B  ; XREF OUT: 0xFFF0C94B:sub_FFF0C94B
  FFF1CD14  3868FF            bra.w   loc_FFF1CC7C  ; XREF OUT: 0xFFF1CC7C:loc_FFF1CC7C
loc_FFF1CD17:
  ; XREF IN: 0xFFF1CCFC(Code_Near_Jump)
  FFF1CD17  FB42E8DA0000      mov.l   #byte_DAE8, r4  ; XREF OUT: 0x0000DAE8:byte_DAE8
  FFF1CD1D  F84400            mov.b   #0, [r4]
  FFF1CD20  3F6602            rtsd    #8, r6-r6
