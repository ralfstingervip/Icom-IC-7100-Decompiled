; ============================================================================
; Function: sub_FFF6276A
; Address:  0xFFF6276A - 0xFFF62817 (size=173 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF61C34 (sub_FFF61C24) [Code_Near_Call]
;   <- 0xFFF637A1 (sub_FFF636E1) [Code_Near_Call]
;   <- 0xFFF64275 (sub_FFF641EA) [Code_Near_Call]
;   <- 0xFFF6463D (sub_FFF6462B) [Code_Near_Call]
;   <- 0xFFF6468E (sub_FFF64684) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF643E3 (sub_FFF643E3) [Code_Near_Call]
;   -> 0xFFF6266F (sub_FFF6266F) [Code_Near_Call]
;   -> 0xFFF626F8 (sub_FFF626F8) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CE25: 'fmt dataLISTIC-7100 Voice Recorder Data'
; ============================================================================

sub_FFF6276A:
  ; XREF IN: 0xFFF61C34(Code_Near_Call), 0xFFF637A1(Code_Near_Call), 0xFFF64275(Code_Near_Call), 0xFFF6463D(Code_Near_Call), 0xFFF6468E(Code_Near_Call)
  FFF6276A  6E6A              pushm   r6-r10
  FFF6276C  6080              sub     #8, sp
  FFF6276E  EF46              mov.l   r4, r6
  FFF62770  EF39              mov.l   r3, r9
  FFF62772  EF1A              mov.l   r1, r10
  FFF62774  EF28              mov.l   r2, r8
  FFF62776  6617              mov.l   #1, r7
  FFF62778  3E0100            mov.l   #0, 8+var_4[sp]
  FFF6277B  6104              cmp     #0, r4
  FFF6277D  211E              bne.b   loc_FFF6279B  ; XREF OUT: 0xFFF6279B:loc_FFF6279B
  FFF6277F  6644              mov.l   #4, r4
  FFF62781  EF02              mov.l   sp, r2
  FFF62783  EF43              mov.l   r4, r3
  FFF62785  EF91              mov.l   r9, r1
  FFF62787  395C1C            bsr.w   sub_FFF643E3  ; XREF OUT: 0xFFF643E3:sub_FFF643E3
  FFF6278A  6101              cmp     #0, r1
  FFF6278C  13                beq.s   loc_FFF6278F  ; XREF OUT: 0xFFF6278F:loc_FFF6278F
  FFF6278D  6607              mov.l   #0, r7
loc_FFF6278F:
  ; XREF IN: 0xFFF6278C(Code_Near_Jump)
  FFF6278F  EF01              mov.l   sp, r1
  FFF62791  39DEFE            bsr.w   sub_FFF6266F  ; XREF OUT: 0xFFF6266F:sub_FFF6266F
  FFF62794  711608            add     #8, r1, r6
  FFF62797  6107              cmp     #0, r7
  FFF62799  2072              beq.b   loc_FFF6280B  ; XREF OUT: 0xFFF6280B:loc_FFF6280B
loc_FFF6279B:
  ; XREF IN: 0xFFF6277D(Code_Near_Jump)
  FFF6279B  A80D              mov.l   8+var_4[sp], r5
  FFF6279D  62C5              add     #0Ch, r5
  FFF6279F  A00D              mov.l   r5, 8+var_4[sp]
  FFF627A1  7EA6              push.l  r6
  FFF627A3  710308            add     #0Ch+var_4, sp, r3
  FFF627A6  FB2225CEF9FF      mov.l   #aFmtDatalistic7, r2; "fmt dataLISTIC-7100 Voice Recorder Data"  ; XREF OUT: 0xFFF9CE25:aFmtDatalistic7
  FFF627AC  EFA1              mov.l   r10, r1
  FFF627AE  EF94              mov.l   r9, r4
  FFF627B0  3948FF            bsr.w   sub_FFF626F8  ; XREF OUT: 0xFFF626F8:sub_FFF626F8
  FFF627B3  6240              add     #4, sp
  FFF627B5  5B88              movu.b  r8, r8
  FFF627B7  6108              cmp     #0, r8
  FFF627B9  2052              beq.b   loc_FFF6280B  ; XREF OUT: 0xFFF6280B:loc_FFF6280B
  FFF627BB  A80D              mov.l   8+var_4[sp], r5
  FFF627BD  6105              cmp     #0, r5
  FFF627BF  204C              beq.b   loc_FFF6280B  ; XREF OUT: 0xFFF6280B:loc_FFF6280B
  FFF627C1  4B15              add     r1, r5
  FFF627C3  6285              add     #8, r5
  FFF627C5  4756              cmp     r5, r6
  FFF627C7  2344              bltu.b  loc_FFF6280B  ; XREF OUT: 0xFFF6280B:loc_FFF6280B
  FFF627C9  A00D              mov.l   r5, 8+var_4[sp]
  FFF627CB  7EA6              push.l  r6
  FFF627CD  710308            add     #0Ch+var_4, sp, r3
  FFF627D0  FB2229CEF9FF      mov.l   #(aFmtDatalistic7+4), r2; "dataLISTIC-7100 Voice Recorder Data"  ; XREF OUT: 0xFFF9CE29
  FFF627D6  EFA1              mov.l   r10, r1
  FFF627D8  EF94              mov.l   r9, r4
  FFF627DA  391EFF            bsr.w   sub_FFF626F8  ; XREF OUT: 0xFFF626F8:sub_FFF626F8
  FFF627DD  6240              add     #4, sp
  FFF627DF  6118              cmp     #1, r8
  FFF627E1  202A              beq.b   loc_FFF6280B  ; XREF OUT: 0xFFF6280B:loc_FFF6280B
  FFF627E3  A80D              mov.l   8+var_4[sp], r5
  FFF627E5  6105              cmp     #0, r5
  FFF627E7  2024              beq.b   loc_FFF6280B  ; XREF OUT: 0xFFF6280B:loc_FFF6280B
  FFF627E9  4B15              add     r1, r5
  FFF627EB  6285              add     #8, r5
  FFF627ED  4756              cmp     r5, r6
  FFF627EF  231C              bltu.b  loc_FFF6280B  ; XREF OUT: 0xFFF6280B:loc_FFF6280B
  FFF627F1  A00D              mov.l   r5, 8+var_4[sp]
  FFF627F3  7EA6              push.l  r6
  FFF627F5  710308            add     #0Ch+var_4, sp, r3
  FFF627F8  FB222DCEF9FF      mov.l   #(aFmtDatalistic7+8), r2; "LISTIC-7100 Voice Recorder Data"  ; XREF OUT: 0xFFF9CE2D
  FFF627FE  EFA1              mov.l   r10, r1
  FFF62800  EF94              mov.l   r9, r4
  FFF62802  39F6FE            bsr.w   sub_FFF626F8  ; XREF OUT: 0xFFF626F8:sub_FFF626F8
  FFF62805  6240              add     #4, sp
  FFF62807  6128              cmp     #2, r8
  FFF62809  2102              bne.b   loc_FFF6280B  ; XREF OUT: 0xFFF6280B:loc_FFF6280B
loc_FFF6280B:
  ; XREF IN: 0xFFF62799(Code_Near_Jump), 0xFFF627B9(Code_Near_Jump), 0xFFF627BF(Code_Near_Jump), 0xFFF627C7(Code_Near_Jump), 0xFFF627E1(Code_Near_Jump), 0xFFF627E7(Code_Near_Jump), 0xFFF627EF(Code_Near_Jump), 0xFFF62809(Code_Near_Jump)
  FFF6280B  A80D              mov.l   8+var_4[sp], r5
  FFF6280D  6105              cmp     #0, r5
  FFF6280F  1B                bne.s   loc_FFF62812  ; XREF OUT: 0xFFF62812:loc_FFF62812
  FFF62810  6607              mov.l   #0, r7
loc_FFF62812:
  ; XREF IN: 0xFFF6280F(Code_Near_Jump)
  FFF62812  EF71              mov.l   r7, r1
  FFF62814  3F6A07            rtsd    #1Ch, r6-r10
