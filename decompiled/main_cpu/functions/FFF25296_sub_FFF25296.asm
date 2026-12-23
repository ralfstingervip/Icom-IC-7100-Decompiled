; ============================================================================
; Function: sub_FFF25296
; Address:  0xFFF25296 - 0xFFF25349 (size=179 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2660C (sub_FFF2652E) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF436EB (sub_FFF436EB) [Code_Near_Call]
;   -> 0xFFF437EF (sub_FFF437EF) [Code_Near_Call]
;   -> 0xFFF2509E (sub_FFF2509E) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9E828: 'ALT-'
;   0xFFF9E82D: 'WX- '
; ============================================================================

sub_FFF25296:
  ; XREF IN: 0xFFF2660C(Code_Near_Call)
  FFF25296  7EA6              push.l  r6
  FFF25298  5B11              movu.b  r1, r1
  FFF2529A  6101              cmp     #0, r1
  FFF2529C  2065              beq.b   loc_FFF25301  ; XREF OUT: 0xFFF25301:loc_FFF25301
  FFF2529E  054DE401          bsr.a   sub_FFF436EB  ; XREF OUT: 0xFFF436EB:sub_FFF436EB
  FFF252A2  FB4250B20000      mov.l   #byte_B250, r4  ; XREF OUT: 0x0000B250:byte_B250
  FFF252A8  F84401            mov.b   #1, [r4]
  FFF252AB  711601            add     #1, r1, r6
  FFF252AE  0541E501          bsr.a   sub_FFF437EF  ; XREF OUT: 0xFFF437EF:sub_FFF437EF
  FFF252B2  6101              cmp     #0, r1
  FFF252B4  201A              beq.b   loc_FFF252CE  ; XREF OUT: 0xFFF252CE:loc_FFF252CE
  FFF252B6  FB52F9AE0000      mov.l   #byte_AEF9, r5  ; XREF OUT: 0x0000AEF9:byte_AEF9
  FFF252BC  F457              btst    #7, [r5].b
  FFF252BE  2010              beq.b   loc_FFF252CE  ; XREF OUT: 0xFFF252CE:loc_FFF252CE
  FFF252C0  FB3251B20000      mov.l   #byte_B251, r3  ; XREF OUT: 0x0000B251:byte_B251
  FFF252C6  FB4228E8F9FF      mov.l   #aAlt, r4; "ALT-"  ; XREF OUT: 0xFFF9E828:aAlt
  FFF252CC  2E0E              bra.b   loc_FFF252DA  ; XREF OUT: 0xFFF252DA:loc_FFF252DA
loc_FFF252CE:
  ; XREF IN: 0xFFF252B4(Code_Near_Jump), 0xFFF252BE(Code_Near_Jump)
  FFF252CE  FB3251B20000      mov.l   #byte_B251, r3  ; XREF OUT: 0x0000B251:byte_B251
  FFF252D4  FB422DE8F9FF      mov.l   #aWx, r4; "WX- "  ; XREF OUT: 0xFFF9E82D:aWx
loc_FFF252DA:
  ; XREF IN: 0xFFF252CC(Code_Near_Jump)
  FFF252DA  5B66              movu.b  r6, r6
  FFF252DC  66A2              mov.l   #0Ah, r2
  FFF252DE  EF65              mov.l   r6, r5
  FFF252E0  FC2325            div     r2, r5
  FFF252E3  E043              mov.l   [r4], [r3]
  FFF252E5  715530            add     #30h, r5, r5 ; '0'
  FFF252E8  FB3255B20000      mov.l   #byte_B255, r3  ; XREF OUT: 0x0000B255:byte_B255
  FFF252EE  C335              mov.b   r5, [r3]
  FFF252F0  EF65              mov.l   r6, r5
  FFF252F2  FC2325            div     r2, r5
  FFF252F5  4F25              mul     r2, r5
  FFF252F7  4356              sub     r5, r6
  FFF252F9  716430            add     #30h, r6, r4 ; '0'
  FFF252FC  803C              mov.b   r4, 1[r3]
  FFF252FE  3F6601            rtsd    #4, r6-r6
loc_FFF25301:
  ; XREF IN: 0xFFF2529C(Code_Near_Jump)
  FFF25301  FB4250B20000      mov.l   #byte_B250, r4  ; XREF OUT: 0x0000B250:byte_B250
  FFF25307  F84400            mov.b   #0, [r4]
  FFF2530A  FB1247B20000      mov.l   #byte_B247, r1  ; XREF OUT: 0x0000B247:byte_B247
  FFF25310  6693              mov.l   #9, r3
  FFF25312  754220            mov.l   #20h, r2 ; ' '
  FFF25315  7F88              sstr.b
  FFF25317  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2531D  F457              btst    #7, [r5].b
  FFF2531F  2127              bne.b   loc_FFF25346  ; XREF OUT: 0xFFF25346:loc_FFF25346
  FFF25321  6040              sub     #4, sp
  FFF25323  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF25329  F456              btst    #6, [r5].b
  FFF2532B  FCDB32            scgeu.l r3
  FFF2532E  FB524C080000      mov.l   #byte_84C, r5  ; XREF OUT: 0x0000084C:byte_84C
  FFF25334  EC52              mov.l   [r5], r2
  FFF25336  F80400            mov.b   #0, 4+var_4[sp]
  FFF25339  FB1247B20000      mov.l   #byte_B247, r1  ; XREF OUT: 0x0000B247:byte_B247
  FFF2533F  6604              mov.l   #0, r4
  FFF25341  395DFD            bsr.w   sub_FFF2509E  ; XREF OUT: 0xFFF2509E:sub_FFF2509E
  FFF25344  6240              add     #4, sp
loc_FFF25346:
  ; XREF IN: 0xFFF2531F(Code_Near_Jump)
  FFF25346  3F6601            rtsd    #4, r6-r6
