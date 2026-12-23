; ============================================================================
; Function: sub_FFF01586
; Address:  0xFFF01586 - 0xFFF01612 (size=140 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF01111 (sub_FFF010DA) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF00A10 (sub_FFF00A10) [Code_Near_Call]
;   -> 0xFFF016DC (sub_FFF016DC) [Code_Near_Call]
;   -> 0xFFF016B8 (sub_FFF016B8) [Code_Near_Call]
;   -> 0xFFF008E1 (sub_FFF008E1) [Code_Near_Call]
;   -> 0xFFF009CB (sub_FFF0097A) [Code_Near_Jump]
; ============================================================================

sub_FFF01586:
  ; XREF IN: 0xFFF01111(Code_Near_Call)
  FFF01586  6E67              pushm   r6-r7
  FFF01588  7EA9              push.l  r9
  FFF0158A  FB42EC350100      mov.l   #byte_135EC, r4  ; XREF OUT: 0x000135EC:byte_135EC
  FFF01590  5B11              movu.b  r1, r1
  FFF01592  FEC145            movu.b  [r1, r4], r5
  FFF01595  7C05              btst    #0, r5
  FFF01597  205D              beq.b   loc_FFF015F4  ; XREF OUT: 0xFFF015F4:loc_FFF015F4
  FFF01599  FB42B0350100      mov.l   #byte_135B0, r4  ; XREF OUT: 0x000135B0:byte_135B0
  FFF0159F  5843              movu.b  [r4], r3
  FFF015A1  FB226A17F0FF      mov.l   #unk_FFF0176A, r2  ; XREF OUT: 0xFFF0176A:unk_FFF0176A
  FFF015A7  4423              cmp     [r2], r3
  FFF015A9  2A4B              bgt.b   loc_FFF015F4  ; XREF OUT: 0xFFF015F4:loc_FFF015F4
  FFF015AB  FB92B8340100      mov.l   #byte_134B8, r9  ; XREF OUT: 0x000134B8:byte_134B8
  FFF015B1  6013              sub     #1, r3
  FFF015B3  EF91              mov.l   r9, r1
  FFF015B5  5B37              movu.b  r3, r7
  FFF015B7  0559F4FF          bsr.a   sub_FFF00A10  ; XREF OUT: 0xFFF00A10:sub_FFF00A10
  FFF015BB  EF1F              mov.l   r1, r15
  FFF015BD  7551FF            cmp     #-1, r1
  FFF015C0  1F                bne.s   loc_FFF015C7  ; XREF OUT: 0xFFF015C7:loc_FFF015C7
  FFF015C1  EF91              mov.l   r9, r1
  FFF015C3  EF72              mov.l   r7, r2
  FFF015C5  2E41              bra.b   loc_FFF01606  ; XREF OUT: 0xFFF01606:loc_FFF01606
loc_FFF015C7:
  ; XREF IN: 0xFFF015C0(Code_Near_Jump)
  FFF015C7  7546FF            mov.l   #-1, r6
  FFF015CA  EFF4              mov.l   r15, r4
loc_FFF015CC:
  ; XREF IN: 0xFFF015E4(Code_Near_Jump)
  FFF015CC  4747              cmp     r4, r7
  FFF015CE  2B10              ble.b   loc_FFF015DE  ; XREF OUT: 0xFFF015DE:loc_FFF015DE
  FFF015D0  EFF2              mov.l   r15, r2
  FFF015D2  EF91              mov.l   r9, r1
  FFF015D4  EFF6              mov.l   r15, r6
  FFF015D6  05060100          bsr.a   sub_FFF016DC  ; XREF OUT: 0xFFF016DC:sub_FFF016DC
  FFF015DA  EF1F              mov.l   r1, r15
  FFF015DC  EF14              mov.l   r1, r4
loc_FFF015DE:
  ; XREF IN: 0xFFF015CE(Code_Near_Jump)
  FFF015DE  7551FF            cmp     #-1, r1
  FFF015E1  15                beq.s   loc_FFF015E6  ; XREF OUT: 0xFFF015E6:loc_FFF015E6
  FFF015E2  4747              cmp     r4, r7
  FFF015E4  2AE8              bgt.b   loc_FFF015CC  ; XREF OUT: 0xFFF015CC:loc_FFF015CC
loc_FFF015E6:
  ; XREF IN: 0xFFF015E1(Code_Near_Jump)
  FFF015E6  EF91              mov.l   r9, r1
  FFF015E8  EF72              mov.l   r7, r2
  FFF015EA  EFF4              mov.l   r15, r4
  FFF015EC  5B63              movu.b  r6, r3
  FFF015EE  05CA0000          bsr.a   sub_FFF016B8  ; XREF OUT: 0xFFF016B8:sub_FFF016B8
  FFF015F2  2E18              bra.b   loc_FFF0160A  ; XREF OUT: 0xFFF0160A:loc_FFF0160A
loc_FFF015F4:
  ; XREF IN: 0xFFF01597(Code_Near_Jump), 0xFFF015A9(Code_Near_Jump)
  FFF015F4  FB42B0350100      mov.l   #byte_135B0, r4  ; XREF OUT: 0x000135B0:byte_135B0
  FFF015FA  5845              movu.b  [r4], r5
  FFF015FC  FB12B8340100      mov.l   #byte_134B8, r1  ; XREF OUT: 0x000134B8:byte_134B8
  FFF01602  6015              sub     #1, r5
  FFF01604  5B52              movu.b  r5, r2
loc_FFF01606:
  ; XREF IN: 0xFFF015C5(Code_Near_Jump)
  FFF01606  05DBF2FF          bsr.a   sub_FFF008E1  ; XREF OUT: 0xFFF008E1:sub_FFF008E1
loc_FFF0160A:
  ; XREF IN: 0xFFF015F2(Code_Near_Jump)
  FFF0160A  7EB9              pop     r9
  FFF0160C  6F67              popm    r6-r7
  FFF0160E  04BDF3FF          bra.a   loc_FFF009CB  ; XREF OUT: 0xFFF009CB:loc_FFF009CB
