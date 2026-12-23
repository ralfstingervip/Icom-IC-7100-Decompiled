; ============================================================================
; Function: sub_FFF411F8
; Address:  0xFFF411F8 - 0xFFF41339 (size=321 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF41682 (sub_FFF41339) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF40572 (sub_FFF40572) [Code_Near_Call]
;   -> 0xFFF42218 (sub_FFF42218) [Code_Near_Call]
;   -> 0xFFF421AC (sub_FFF421AC) [Code_Near_Call]
;   -> 0xFFF4311E (sub_FFF4311E) [Code_Near_Call]
;   -> 0xFFF36573 (sub_FFF36573) [Code_Near_Call]
;   -> 0xFFF4050A (sub_FFF4050A) [Code_Near_Call]
;   -> 0xFFF421E2 (sub_FFF421E2) [Code_Near_Call]
; ============================================================================

sub_FFF411F8:
  ; XREF IN: 0xFFF41682(Code_Near_Call)
  FFF411F8  6E6D              pushm   r6-r13
  FFF411FA  660B              mov.l   #0, r11
  FFF411FC  EF1C              mov.l   r1, r12
  FFF411FE  EFB1              mov.l   r11, r1
  FFF41200  0572F3FF          bsr.a   sub_FFF40572  ; XREF OUT: 0xFFF40572:sub_FFF40572
  FFF41204  EFB9              mov.l   r11, r9
  FFF41206  EFBA              mov.l   r11, r10
  FFF41208  6101              cmp     #0, r1
  FFF4120A  13                beq.s   loc_FFF4120D  ; XREF OUT: 0xFFF4120D:loc_FFF4120D
  FFF4120B  6619              mov.l   #1, r9
loc_FFF4120D:
  ; XREF IN: 0xFFF4120A(Code_Near_Jump)
  FFF4120D  6611              mov.l   #1, r1
  FFF4120F  0563F3FF          bsr.a   sub_FFF40572  ; XREF OUT: 0xFFF40572:sub_FFF40572
  FFF41213  6101              cmp     #0, r1
  FFF41215  13                beq.s   loc_FFF41218  ; XREF OUT: 0xFFF41218:loc_FFF41218
  FFF41216  661A              mov.l   #1, r10
loc_FFF41218:
  ; XREF IN: 0xFFF41215(Code_Near_Jump)
  FFF41218  6109              cmp     #0, r9
  FFF4121A  1E                bne.s   loc_FFF41220  ; XREF OUT: 0xFFF41220:loc_FFF41220
  FFF4121B  610A              cmp     #0, r10
  FFF4121D  3A0801            beq.w   loc_FFF41325  ; XREF OUT: 0xFFF41325:loc_FFF41325
loc_FFF41220:
  ; XREF IN: 0xFFF4121A(Code_Near_Jump)
  FFF41220  6607              mov.l   #0, r7
  FFF41222  EF78              mov.l   r7, r8
  FFF41224  6109              cmp     #0, r9
  FFF41226  200F              beq.b   loc_FFF41235  ; XREF OUT: 0xFFF41235:loc_FFF41235
  FFF41228  FBD2E8D50000      mov.l   #byte_D5E8, r13  ; XREF OUT: 0x0000D5E8:byte_D5E8
  FFF4122E  58D1              movu.b  [r13], r1
  FFF41230  39E80F            bsr.w   sub_FFF42218  ; XREF OUT: 0xFFF42218:sub_FFF42218
  FFF41233  EF17              mov.l   r1, r7
loc_FFF41235:
  ; XREF IN: 0xFFF41226(Code_Near_Jump)
  FFF41235  610A              cmp     #0, r10
  FFF41237  200F              beq.b   loc_FFF41246  ; XREF OUT: 0xFFF41246:loc_FFF41246
  FFF41239  FB5E03C008        mov.l   #byte_8C003, r5  ; XREF OUT: 0x0008C003:byte_8C003
  FFF4123E  F55740            btst    #7, 40h[r5].b
  FFF41241  FCDB52            scgeu.l r5
  FFF41244  EF58              mov.l   r5, r8
loc_FFF41246:
  ; XREF IN: 0xFFF41237(Code_Near_Jump)
  FFF41246  FBD2E8D50000      mov.l   #byte_D5E8, r13  ; XREF OUT: 0x0000D5E8:byte_D5E8
  FFF4124C  58D1              movu.b  [r13], r1
  FFF4124E  395E0F            bsr.w   sub_FFF421AC  ; XREF OUT: 0xFFF421AC:sub_FFF421AC
  FFF41251  6101              cmp     #0, r1
  FFF41253  2013              beq.b   loc_FFF41266  ; XREF OUT: 0xFFF41266:loc_FFF41266
  FFF41255  FB529C070000      mov.l   #byte_79C, r5  ; XREF OUT: 0x0000079C:byte_79C
  FFF4125B  F452              btst    #2, [r5].b
  FFF4125D  FCDB52            scgeu.l r5
  FFF41260  FD74D501          xor     #1, r5
  FFF41264  2127              bne.b   loc_FFF4128B  ; XREF OUT: 0xFFF4128B:loc_FFF4128B
loc_FFF41266:
  ; XREF IN: 0xFFF41253(Code_Near_Jump)
  FFF41266  5B88              movu.b  r8, r8
  FFF41268  6108              cmp     #0, r8
  FFF4126A  1A                bne.s   loc_FFF41274  ; XREF OUT: 0xFFF41274:loc_FFF41274
  FFF4126B  58D1              movu.b  [r13], r1
  FFF4126D  393F0F            bsr.w   sub_FFF421AC  ; XREF OUT: 0xFFF421AC:sub_FFF421AC
  FFF41270  6101              cmp     #0, r1
  FFF41272  2119              bne.b   loc_FFF4128B  ; XREF OUT: 0xFFF4128B:loc_FFF4128B
loc_FFF41274:
  ; XREF IN: 0xFFF4126A(Code_Near_Jump)
  FFF41274  6107              cmp     #0, r7
  FFF41276  3B9D00            bne.w   loc_FFF41313  ; XREF OUT: 0xFFF41313:loc_FFF41313
  FFF41279  FB529C070000      mov.l   #byte_79C, r5  ; XREF OUT: 0x0000079C:byte_79C
  FFF4127F  F452              btst    #2, [r5].b
  FFF41281  FCDB52            scgeu.l r5
  FFF41284  FD74D501          xor     #1, r5
  FFF41288  3A8B00            beq.w   loc_FFF41313  ; XREF OUT: 0xFFF41313:loc_FFF41313
loc_FFF4128B:
  ; XREF IN: 0xFFF41264(Code_Near_Jump), 0xFFF41272(Code_Near_Jump)
  FFF4128B  610A              cmp     #0, r10
  FFF4128D  203E              beq.b   loc_FFF412CB  ; XREF OUT: 0xFFF412CB:loc_FFF412CB
  FFF4128F  058F1E00          bsr.a   sub_FFF4311E  ; XREF OUT: 0xFFF4311E:sub_FFF4311E
  FFF41293  FB528C070000      mov.l   #byte_78C, r5  ; XREF OUT: 0x0000078C:byte_78C
  FFF41299  F052              bset    #2, [r5].b
  FFF4129B  FB5284070000      mov.l   #byte_784, r5  ; XREF OUT: 0x00000784:byte_784
  FFF412A1  B951              movu.w  8[r5], r1
  FFF412A3  FB6E03C008        mov.l   #byte_8C003, r6  ; XREF OUT: 0x0008C003:byte_8C003
  FFF412A8  05CB52FF          bsr.a   sub_FFF36573  ; XREF OUT: 0xFFF36573:sub_FFF36573
  FFF412AC  FB2A8F01          mov.l   #18Fh, r2
  FFF412B0  6621              mov.l   #2, r1
  FFF412B2  0558F2FF          bsr.a   sub_FFF4050A  ; XREF OUT: 0xFFF4050A:sub_FFF4050A
loc_FFF412B6:
  ; XREF IN: 0xFFF412C9(Code_Near_Jump)
  FFF412B6  F56740            btst    #7, 40h[r6].b
  FFF412B9  FCDB52            scgeu.l r5
  FFF412BC  715800            add     #0, r5, r8
  FFF412BF  200C              beq.b   loc_FFF412CB  ; XREF OUT: 0xFFF412CB:loc_FFF412CB
  FFF412C1  6621              mov.l   #2, r1
  FFF412C3  05AFF2FF          bsr.a   sub_FFF40572  ; XREF OUT: 0xFFF40572:sub_FFF40572
  FFF412C7  6101              cmp     #0, r1
  FFF412C9  20ED              beq.b   loc_FFF412B6  ; XREF OUT: 0xFFF412B6:loc_FFF412B6
loc_FFF412CB:
  ; XREF IN: 0xFFF4128D(Code_Near_Jump), 0xFFF412BF(Code_Near_Jump)
  FFF412CB  6109              cmp     #0, r9
  FFF412CD  2046              beq.b   loc_FFF41313  ; XREF OUT: 0xFFF41313:loc_FFF41313
  FFF412CF  5BCC              movu.b  r12, r12
  FFF412D1  610C              cmp     #0, r12
  FFF412D3  213E              bne.b   loc_FFF41311  ; XREF OUT: 0xFFF41311:loc_FFF41311
  FFF412D5  5B88              movu.b  r8, r8
  FFF412D7  6108              cmp     #0, r8
  FFF412D9  2138              bne.b   loc_FFF41311  ; XREF OUT: 0xFFF41311:loc_FFF41311
  FFF412DB  05431E00          bsr.a   sub_FFF4311E  ; XREF OUT: 0xFFF4311E:sub_FFF4311E
  FFF412DF  58D1              movu.b  [r13], r1
  FFF412E1  6602              mov.l   #0, r2
  FFF412E3  39FF0E            bsr.w   sub_FFF421E2  ; XREF OUT: 0xFFF421E2:sub_FFF421E2
  FFF412E6  FB5284070000      mov.l   #byte_784, r5  ; XREF OUT: 0x00000784:byte_784
  FFF412EC  B951              movu.w  8[r5], r1
  FFF412EE  058552FF          bsr.a   sub_FFF36573  ; XREF OUT: 0xFFF36573:sub_FFF36573
  FFF412F2  FB2A3301          mov.l   #133h, r2
  FFF412F6  6621              mov.l   #2, r1
  FFF412F8  0512F2FF          bsr.a   sub_FFF4050A  ; XREF OUT: 0xFFF4050A:sub_FFF4050A
loc_FFF412FC:
  ; XREF IN: 0xFFF4130E(Code_Near_Jump)
  FFF412FC  58D1              movu.b  [r13], r1
  FFF412FE  391A0F            bsr.w   sub_FFF42218  ; XREF OUT: 0xFFF42218:sub_FFF42218
  FFF41301  711700            add     #0, r1, r7
  FFF41304  200F              beq.b   loc_FFF41313  ; XREF OUT: 0xFFF41313:loc_FFF41313
  FFF41306  6621              mov.l   #2, r1
  FFF41308  056AF2FF          bsr.a   sub_FFF40572  ; XREF OUT: 0xFFF40572:sub_FFF40572
  FFF4130C  6101              cmp     #0, r1
  FFF4130E  20EE              beq.b   loc_FFF412FC  ; XREF OUT: 0xFFF412FC:loc_FFF412FC
  FFF41310  0B                bra.s   loc_FFF41313  ; XREF OUT: 0xFFF41313:loc_FFF41313
loc_FFF41311:
  ; XREF IN: 0xFFF412D3(Code_Near_Jump), 0xFFF412D9(Code_Near_Jump)
  FFF41311  6607              mov.l   #0, r7
loc_FFF41313:
  ; XREF IN: 0xFFF41276(Code_Near_Jump), 0xFFF41288(Code_Near_Jump), 0xFFF412CD(Code_Near_Jump), 0xFFF41304(Code_Near_Jump), 0xFFF41310(Code_Near_Jump)
  FFF41313  6109              cmp     #0, r9
  FFF41315  16                beq.s   loc_FFF4131B  ; XREF OUT: 0xFFF4131B:loc_FFF4131B
  FFF41316  6107              cmp     #0, r7
  FFF41318  13                beq.s   loc_FFF4131B  ; XREF OUT: 0xFFF4131B:loc_FFF4131B
  FFF41319  661B              mov.l   #1, r11
loc_FFF4131B:
  ; XREF IN: 0xFFF41315(Code_Near_Jump), 0xFFF41318(Code_Near_Jump)
  FFF4131B  610A              cmp     #0, r10
  FFF4131D  10                beq.s   loc_FFF41325  ; XREF OUT: 0xFFF41325:loc_FFF41325
  FFF4131E  5B88              movu.b  r8, r8
  FFF41320  6108              cmp     #0, r8
  FFF41322  13                beq.s   loc_FFF41325  ; XREF OUT: 0xFFF41325:loc_FFF41325
  FFF41323  781B              bset    #1, r11
loc_FFF41325:
  ; XREF IN: 0xFFF4121D(Code_Near_Jump), 0xFFF4131D(Code_Near_Jump), 0xFFF41322(Code_Near_Jump)
  FFF41325  6109              cmp     #0, r9
  FFF41327  14                beq.s   loc_FFF4132B  ; XREF OUT: 0xFFF4132B:loc_FFF4132B
  FFF41328  610A              cmp     #0, r10
  FFF4132A  1A                bne.s   loc_FFF41334  ; XREF OUT: 0xFFF41334:loc_FFF41334
loc_FFF4132B:
  ; XREF IN: 0xFFF41327(Code_Near_Jump)
  FFF4132B  FB4290DA0000      mov.l   #byte_DA90, r4  ; XREF OUT: 0x0000DA90:byte_DA90
  FFF41331  F84400            mov.b   #0, [r4]
loc_FFF41334:
  ; XREF IN: 0xFFF4132A(Code_Near_Jump)
  FFF41334  5BB1              movu.b  r11, r1
  FFF41336  3F6D08            rtsd    #20h, r6-r13
