; ============================================================================
; Function: sub_FFF7057E
; Address:  0xFFF7057E - 0xFFF70636 (size=184 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF7042B (sub_FFF703EC) [Code_Near_Call]
;   <- 0xFFF7140B (sub_FFF71378) [Code_Near_Call]
;   <- 0xFFF7144F (sub_FFF71441) [Code_Near_Call]
;   <- 0xFFF714AB (sub_FFF71491) [Code_Near_Call]
;   <- 0xFFF71564 (sub_FFF71556) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF70372 (sub_FFF70372) [Code_Near_Call]
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
; ============================================================================

sub_FFF7057E:
  ; XREF IN: 0xFFF7042B(Code_Near_Call), 0xFFF7140B(Code_Near_Call), 0xFFF7144F(Code_Near_Call), 0xFFF714AB(Code_Near_Call), 0xFFF71564(Code_Near_Call)
  FFF7057E  6E6B              pushm   r6-r11
  FFF70580  FBB2B02B0100      mov.l   #byte_12BB0, r11  ; XREF OUT: 0x00012BB0:byte_12BB0
  FFF70586  EF29              mov.l   r2, r9
  FFF70588  EF1A              mov.l   r1, r10
  FFF7058A  FB8E007008        mov.l   #ICU_IR_BASE, r8  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF7058F  F8B401            mov.b   #1, [r11]
  FFF70592  FB6E408208        mov.l   #SCI0_BASE, r6  ; XREF OUT: 0x00088240:SCI0_BASE
  FFF70597  3C62A0            mov.b   #-60h, 2[r6]
  FFF7059A  F56504            btst    #5, 4[r6].b
  FFF7059D  11                beq.s   loc_FFF705A6  ; XREF OUT: 0xFFF705A6:loc_FFF705A6
  FFF7059E  F16D04            bclr    #5, 4[r6].b
loc_FFF705A1:
  ; XREF IN: 0xFFF705A4(Code_Near_Jump)
  FFF705A1  F56504            btst    #5, 4[r6].b
  FFF705A4  21FD              bne.b   loc_FFF705A1  ; XREF OUT: 0xFFF705A1:loc_FFF705A1
loc_FFF705A6:
  ; XREF IN: 0xFFF7059D(Code_Near_Jump)
  FFF705A6  F56404            btst    #4, 4[r6].b
  FFF705A9  11                beq.s   loc_FFF705B2  ; XREF OUT: 0xFFF705B2:loc_FFF705B2
  FFF705AA  F16C04            bclr    #4, 4[r6].b
loc_FFF705AD:
  ; XREF IN: 0xFFF705B0(Code_Near_Jump)
  FFF705AD  F56404            btst    #4, 4[r6].b
  FFF705B0  21FD              bne.b   loc_FFF705AD  ; XREF OUT: 0xFFF705AD:loc_FFF705AD
loc_FFF705B2:
  ; XREF IN: 0xFFF705A9(Code_Near_Jump)
  FFF705B2  F56304            btst    #3, 4[r6].b
  FFF705B5  11                beq.s   loc_FFF705BE  ; XREF OUT: 0xFFF705BE:loc_FFF705BE
  FFF705B6  F16B04            bclr    #3, 4[r6].b
loc_FFF705B9:
  ; XREF IN: 0xFFF705BC(Code_Near_Jump)
  FFF705B9  F56304            btst    #3, 4[r6].b
  FFF705BC  21FD              bne.b   loc_FFF705B9  ; XREF OUT: 0xFFF705B9:loc_FFF705B9
loc_FFF705BE:
  ; XREF IN: 0xFFF705B5(Code_Near_Jump)
  FFF705BE  FB7E50C300        mov.l   #byte_C350, r7  ; XREF OUT: 0x0000C350:byte_C350
loc_FFF705C3:
  ; XREF IN: 0xFFF705E4(Code_Near_Jump), 0xFFF705FD(Code_Near_Jump)
  FFF705C3  F580D8            btst    #0, 0D8h[r8].b
  FFF705C6  FCDB52            scgeu.l r5
  FFF705C9  211D              bne.b   loc_FFF705E6  ; XREF OUT: 0xFFF705E6:loc_FFF705E6
  FFF705CB  6017              sub     #1, r7
  FFF705CD  5F77              movu.w  r7, r7
  FFF705CF  6107              cmp     #0, r7
  FFF705D1  210D              bne.b   loc_FFF705DE  ; XREF OUT: 0xFFF705DE:loc_FFF705DE
  FFF705D3  3C6200            mov.b   #0, 2[r6]
  FFF705D6  FB12000962C0      mov.l   #-3F9DF700h, r1
  FFF705DC  2E4D              bra.b   loc_FFF70629  ; XREF OUT: 0xFFF70629:loc_FFF70629
loc_FFF705DE:
  ; XREF IN: 0xFFF705D1(Code_Near_Jump)
  FFF705DE  6631              mov.l   #3, r1
  FFF705E0  0592FDFF          bsr.a   sub_FFF70372  ; XREF OUT: 0xFFF70372:sub_FFF70372
  FFF705E4  2EDF              bra.b   loc_FFF705C3  ; XREF OUT: 0xFFF705C3:loc_FFF705C3
loc_FFF705E6:
  ; XREF IN: 0xFFF705C9(Code_Near_Jump)
  FFF705E6  FD3895            movu.b  [r9+], r5
  FFF705E9  FB428ED2F9FF      mov.l   #unk_FFF9D28E, r4  ; XREF OUT: 0xFFF9D28E:unk_FFF9D28E
  FFF705EF  FEC545            movu.b  [r5, r4], r5
  FFF705F2  601A              sub     #1, r10
  FFF705F4  5FAA              movu.w  r10, r10
  FFF705F6  F188D8            bclr    #0, 0D8h[r8].b
  FFF705F9  80ED              mov.b   r5, 3[r6]
  FFF705FB  610A              cmp     #0, r10
  FFF705FD  21C6              bne.b   loc_FFF705C3  ; XREF OUT: 0xFFF705C3:loc_FFF705C3
  FFF705FF  2E1B              bra.b   loc_FFF7061A  ; XREF OUT: 0xFFF7061A:loc_FFF7061A
loc_FFF70601:
  ; XREF IN: 0xFFF7061D(Code_Near_Jump)
  FFF70601  6017              sub     #1, r7
  FFF70603  5F77              movu.w  r7, r7
  FFF70605  6107              cmp     #0, r7
  FFF70607  210D              bne.b   loc_FFF70614  ; XREF OUT: 0xFFF70614:loc_FFF70614
  FFF70609  3C6200            mov.b   #0, 2[r6]
  FFF7060C  FB12002162C0      mov.l   #-3F9DDF00h, r1
  FFF70612  2E17              bra.b   loc_FFF70629  ; XREF OUT: 0xFFF70629:loc_FFF70629
loc_FFF70614:
  ; XREF IN: 0xFFF70607(Code_Near_Jump)
  FFF70614  6631              mov.l   #3, r1
  FFF70616  055CFDFF          bsr.a   sub_FFF70372  ; XREF OUT: 0xFFF70372:sub_FFF70372
loc_FFF7061A:
  ; XREF IN: 0xFFF705FF(Code_Near_Jump)
  FFF7061A  F56204            btst    #2, 4[r6].b
  FFF7061D  20E4              beq.b   loc_FFF70601  ; XREF OUT: 0xFFF70601:loc_FFF70601
  FFF7061F  6601              mov.l   #0, r1
  FFF70621  3C6200            mov.b   #0, 2[r6]
  FFF70624  C3B1              mov.b   r1, [r11]
  FFF70626  3F6B06            rtsd    #18h, r6-r11
loc_FFF70629:
  ; XREF IN: 0xFFF705DC(Code_Near_Jump), 0xFFF70612(Code_Near_Jump)
  FFF70629  051CFCFF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF7062D  F8B400            mov.b   #0, [r11]
  FFF70630  FB16FE            mov.l   #-2, r1
  FFF70633  3F6B06            rtsd    #18h, r6-r11
