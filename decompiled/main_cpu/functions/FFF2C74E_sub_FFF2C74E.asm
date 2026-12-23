; ============================================================================
; Function: sub_FFF2C74E
; Address:  0xFFF2C74E - 0xFFF2C813 (size=197 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF38DD1 (sub_FFF38DCF) [Code_Near_Call]
;   <- 0xFFF38DDE (sub_FFF38DD8) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF54E36 (sub_FFF54E36) [Code_Near_Call]
;   -> 0xFFF54DC9 (sub_FFF54DC9) [Code_Near_Call]
;   -> 0xFFF4875B (sub_FFF4875B) [Code_Near_Call]
;   -> 0xFFF4A8FB (sub_FFF4A8FB) [Code_Near_Call]
;   -> 0xFFF4A8A1 (sub_FFF4A8A1) [Code_Near_Call]
;   -> 0xFFF54DF9 (sub_FFF54DF9) [Code_Near_Call]
;   -> 0xFFF54E12 (sub_FFF54E12) [Code_Near_Call]
;   -> 0xFFF2C70E (sub_FFF2C70E) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
; ============================================================================

sub_FFF2C74E:
  ; XREF IN: 0xFFF38DD1(Code_Near_Call), 0xFFF38DDE(Code_Near_Call)
  FFF2C74E  6E67              pushm   r6-r7
  FFF2C750  60C0              sub     #0Ch, sp
  FFF2C752  5B17              movu.b  r1, r7
  FFF2C754  05E28602          bsr.a   sub_FFF54E36  ; XREF OUT: 0xFFF54E36:sub_FFF54E36
  FFF2C758  6626              mov.l   #2, r6
  FFF2C75A  6101              cmp     #0, r1
  FFF2C75C  3BA300            bne.w   loc_FFF2C7FF  ; XREF OUT: 0xFFF2C7FF:loc_FFF2C7FF
  FFF2C75F  056A8602          bsr.a   sub_FFF54DC9  ; XREF OUT: 0xFFF54DC9:sub_FFF54DC9
  FFF2C763  6101              cmp     #0, r1
  FFF2C765  3A9A00            beq.w   loc_FFF2C7FF  ; XREF OUT: 0xFFF2C7FF:loc_FFF2C7FF
  FFF2C768  6107              cmp     #0, r7
  FFF2C76A  3A9100            beq.w   loc_FFF2C7FB  ; XREF OUT: 0xFFF2C7FB:loc_FFF2C7FB
  FFF2C76D  05EEBF01          bsr.a   sub_FFF4875B  ; XREF OUT: 0xFFF4875B:sub_FFF4875B
  FFF2C771  EF16              mov.l   r1, r6
  FFF2C773  7401FFFFFF7F      cmp     #7FFFFFFFh, r1
  FFF2C779  2057              beq.b   loc_FFF2C7D0  ; XREF OUT: 0xFFF2C7D0:loc_FFF2C7D0
  FFF2C77B  6607              mov.l   #0, r7
  FFF2C77D  6106              cmp     #0, r6
  FFF2C77F  2806              bge.b   loc_FFF2C785  ; XREF OUT: 0xFFF2C785:loc_FFF2C785
  FFF2C781  6617              mov.l   #1, r7
  FFF2C783  7E16              neg     r6
loc_FFF2C785:
  ; XREF IN: 0xFFF2C77F(Code_Near_Jump)
  FFF2C785  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF2C78B  59459B            movu.b  9Bh[r4], r5
  FFF2C78E  EF61              mov.l   r6, r1
  FFF2C790  6105              cmp     #0, r5
  FFF2C792  2120              bne.b   loc_FFF2C7B2  ; XREF OUT: 0xFFF2C7B2:loc_FFF2C7B2
  FFF2C794  0567E101          bsr.a   sub_FFF4A8FB  ; XREF OUT: 0xFFF4A8FB:sub_FFF4A8FB
  FFF2C798  711505            add     #5, r1, r5
  FFF2C79B  FD74950A          divu    #0Ah, r5
  FFF2C79F  63A5              mul     #0Ah, r5
  FFF2C7A1  EF51              mov.l   r5, r1
  FFF2C7A3  7705A08601        cmp     #186A0h, r5
  FFF2C7A8  241A              bgtu.b  loc_FFF2C7C2  ; XREF OUT: 0xFFF2C7C2:loc_FFF2C7C2
  FFF2C7AA  05F7E001          bsr.a   sub_FFF4A8A1  ; XREF OUT: 0xFFF4A8A1:sub_FFF4A8A1
  FFF2C7AE  EF15              mov.l   r1, r5
  FFF2C7B0  2E19              bra.b   loc_FFF2C7C9  ; XREF OUT: 0xFFF2C7C9:loc_FFF2C7C9
loc_FFF2C7B2:
  ; XREF IN: 0xFFF2C792(Code_Near_Jump)
  FFF2C7B2  711505            add     #5, r1, r5
  FFF2C7B5  FD74950A          divu    #0Ah, r5
  FFF2C7B9  63A5              mul     #0Ah, r5
  FFF2C7BB  7705940105        cmp     #50194h, r5
  FFF2C7C0  2509              bleu.b  loc_FFF2C7C9  ; XREF OUT: 0xFFF2C7C9:loc_FFF2C7C9
loc_FFF2C7C2:
  ; XREF IN: 0xFFF2C7A8(Code_Near_Jump)
  FFF2C7C2  FB62FFFFFF7F      mov.l   #7FFFFFFFh, r6
  FFF2C7C8  08                bra.s   loc_FFF2C7D0  ; XREF OUT: 0xFFF2C7D0:loc_FFF2C7D0
loc_FFF2C7C9:
  ; XREF IN: 0xFFF2C7B0(Code_Near_Jump), 0xFFF2C7C0(Code_Near_Jump)
  FFF2C7C9  EF56              mov.l   r5, r6
  FFF2C7CB  6107              cmp     #0, r7
  FFF2C7CD  13                beq.s   loc_FFF2C7D0  ; XREF OUT: 0xFFF2C7D0:loc_FFF2C7D0
  FFF2C7CE  7E16              neg     r6
loc_FFF2C7D0:
  ; XREF IN: 0xFFF2C779(Code_Near_Jump), 0xFFF2C7C8(Code_Near_Jump), 0xFFF2C7CD(Code_Near_Jump)
  FFF2C7D0  EF01              mov.l   sp, r1
  FFF2C7D2  6602              mov.l   #0, r2
  FFF2C7D4  05258602          bsr.a   sub_FFF54DF9  ; XREF OUT: 0xFFF54DF9:sub_FFF54DF9
  FFF2C7D8  710104            add     #0Ch+var_8, sp, r1
  FFF2C7DB  6602              mov.l   #0, r2
  FFF2C7DD  05358602          bsr.a   sub_FFF54E12  ; XREF OUT: 0xFFF54E12:sub_FFF54E12
  FFF2C7E1  A086              mov.l   r6, 0Ch+var_4[sp]
  FFF2C7E3  EF01              mov.l   sp, r1
  FFF2C7E5  3929FF            bsr.w   sub_FFF2C70E  ; XREF OUT: 0xFFF2C70E:sub_FFF2C70E
  FFF2C7E8  7406FFFFFF7F      cmp     #7FFFFFFFh, r6
  FFF2C7EE  210D              bne.b   loc_FFF2C7FB  ; XREF OUT: 0xFFF2C7FB:loc_FFF2C7FB
  FFF2C7F0  6603              mov.l   #0, r3
  FFF2C7F2  6612              mov.l   #1, r2
  FFF2C7F4  75414A            mov.l   #4Ah, r1 ; 'J'
  FFF2C7F7  05B747FE          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
loc_FFF2C7FB:
  ; XREF IN: 0xFFF2C76A(Code_Near_Jump), 0xFFF2C7EE(Code_Near_Jump)
  FFF2C7FB  6636              mov.l   #3, r6
  FFF2C7FD  2E11              bra.b   loc_FFF2C80E  ; XREF OUT: 0xFFF2C80E:loc_FFF2C80E
loc_FFF2C7FF:
  ; XREF IN: 0xFFF2C75C(Code_Near_Jump), 0xFFF2C765(Code_Near_Jump)
  FFF2C7FF  6107              cmp     #0, r7
  FFF2C801  200D              beq.b   loc_FFF2C80E  ; XREF OUT: 0xFFF2C80E:loc_FFF2C80E
  FFF2C803  6603              mov.l   #0, r3
  FFF2C805  6612              mov.l   #1, r2
  FFF2C807  754149            mov.l   #49h, r1 ; 'I'
  FFF2C80A  05A447FE          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
loc_FFF2C80E:
  ; XREF IN: 0xFFF2C7FD(Code_Near_Jump), 0xFFF2C801(Code_Near_Jump)
  FFF2C80E  EF61              mov.l   r6, r1
  FFF2C810  3F6705            rtsd    #14h, r6-r7
