; ============================================================================
; Function: sub_FFF71CE0
; Address:  0xFFF71CE0 - 0xFFF71DA8 (size=200 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7A5C6 (sub_FFF7A5C6) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF71ADE (sub_FFF71ADE) [Code_Near_Call]
; ============================================================================

sub_FFF71CE0:
  ; XREF IN: 0xFFF7A5C6(Code_Near_Jump)
  FFF71CE0  7EA6              push.l  r6
  FFF71CE2  EF25              mov.l   r2, r5
  FFF71CE4  EF16              mov.l   r1, r6
  FFF71CE6  755280            cmp     #-80h, r2
  FFF71CE9  220C              bgeu.b  loc_FFF71CF5  ; XREF OUT: 0xFFF71CF5:loc_FFF71CF5
  FFF71CEB  6105              cmp     #0, r5
  FFF71CED  3AB600            beq.w   loc_FFF71DA3  ; XREF OUT: 0xFFF71DA3:loc_FFF71DA3
  FFF71CF0  C365              mov.b   r5, [r6]
  FFF71CF2  389F00            bra.w   loc_FFF71D91  ; XREF OUT: 0xFFF71D91:loc_FFF71D91
loc_FFF71CF5:
  ; XREF IN: 0xFFF71CE9(Code_Near_Jump)
  FFF71CF5  770500E000        cmp     #0E000h, r5
  FFF71CFA  2335              bltu.b  loc_FFF71D2F  ; XREF OUT: 0xFFF71D2F:loc_FFF71D2F
  FFF71CFC  770558E700        cmp     #0E758h, r5
  FFF71D01  222E              bgeu.b  loc_FFF71D2F  ; XREF OUT: 0xFFF71D2F:loc_FFF71D2F
  FFF71D03  73550020FF        add     #-0E000h, r5, r5
  FFF71D08  7542BC            mov.l   #-44h, r2
  FFF71D0B  EF54              mov.l   r5, r4
  FFF71D0D  FC2724            divu    r2, r4
  FFF71D10  4F24              mul     r2, r4
  FFF71D12  FF0345            sub     r4, r5, r3
  FFF71D15  FC2725            divu    r2, r5
  FFF71D18  7255F000          add     #0F0h, r5, r5
  FFF71D1C  FD2065            mov.b   r5, [r6+]
  FFF71D1F  75533F            cmp     #3Fh, r3 ; '?'
  FFF71D22  2806              bge.b   loc_FFF71D28  ; XREF OUT: 0xFFF71D28:loc_FFF71D28
  FFF71D24  713340            add     #40h, r3, r3 ; '@'
  FFF71D27  0C                bra.s   loc_FFF71D2B  ; XREF OUT: 0xFFF71D2B:loc_FFF71D2B
loc_FFF71D28:
  ; XREF IN: 0xFFF71D22(Code_Near_Jump)
  FFF71D28  713341            add     #41h, r3, r3 ; 'A'
loc_FFF71D2B:
  ; XREF IN: 0xFFF71D27(Code_Near_Jump)
  FFF71D2B  C363              mov.b   r3, [r6]
  FFF71D2D  2E6B              bra.b   loc_FFF71D98  ; XREF OUT: 0xFFF71D98:loc_FFF71D98
loc_FFF71D2F:
  ; XREF IN: 0xFFF71CFA(Code_Near_Jump), 0xFFF71D01(Code_Near_Jump)
  FFF71D2F  FB22D9D3F9FF      mov.l   #unk_FFF9D3D9, r2  ; XREF OUT: 0xFFF9D3D9:unk_FFF9D3D9
  FFF71D35  FD8854            shlr    #8, r5, r4
  FFF71D38  FEC423            movu.b  [r4, r2], r3
  FFF71D3B  6103              cmp     #0, r3
  FFF71D3D  2060              beq.b   loc_FFF71D9D  ; XREF OUT: 0xFFF71D9D:loc_FFF71D9D
  FFF71D3F  7132FF            add     #-1, r3, r2
  FFF71D42  FB32166EF9FF      mov.l   #unk_FFF96E16, r3  ; XREF OUT: 0xFFF96E16:unk_FFF96E16
  FFF71D48  FED234            movu.w  [r2, r3], r4
  FFF71D4B  FB12D9D4F9FF      mov.l   #unk_FFF9D4D9, r1  ; XREF OUT: 0xFFF9D4D9:unk_FFF9D4D9
  FFF71D51  FEC213            movu.b  [r2, r1], r3
  FFF71D54  75543A            cmp     #3Ah, r4 ; ':'
  FFF71D57  2913              blt.b   loc_FFF71D6A  ; XREF OUT: 0xFFF71D6A:loc_FFF71D6A
  FFF71D59  7144C6            add     #-3Ah, r4, r4
  FFF71D5C  4B43              add     r4, r3
  FFF71D5E  7EA3              push.l  r3
  FFF71D60  6603              mov.l   #0, r3
  FFF71D62  FB22E608F9FF      mov.l   #unk_FFF908E6, r2  ; XREF OUT: 0xFFF908E6:unk_FFF908E6
  FFF71D68  2E12              bra.b   loc_FFF71D7A  ; XREF OUT: 0xFFF71D7A:loc_FFF71D7A
loc_FFF71D6A:
  ; XREF IN: 0xFFF71D57(Code_Near_Jump)
  FFF71D6A  4B43              add     r4, r3
  FFF71D6C  7EA3              push.l  r3
  FFF71D6E  FB329FD3F9FF      mov.l   #unk_FFF9D39F, r3  ; XREF OUT: 0xFFF9D39F:unk_FFF9D39F
  FFF71D74  FB22FE07F9FF      mov.l   #unk_FFF907FE, r2  ; XREF OUT: 0xFFF907FE:unk_FFF907FE
loc_FFF71D7A:
  ; XREF IN: 0xFFF71D68(Code_Near_Jump)
  FFF71D7A  EF51              mov.l   r5, r1
  FFF71D7C  3962FD            bsr.w   sub_FFF71ADE  ; XREF OUT: 0xFFF71ADE:sub_FFF71ADE
  FFF71D7F  6240              add     #4, sp
  FFF71D81  6101              cmp     #0, r1
  FFF71D83  201A              beq.b   loc_FFF71D9D  ; XREF OUT: 0xFFF71D9D:loc_FFF71D9D
  FFF71D85  FD8814            shlr    #8, r1, r4
  FFF71D88  C364              mov.b   r4, [r6]
  FFF71D8A  5B44              movu.b  r4, r4
  FFF71D8C  6104              cmp     #0, r4
  FFF71D8E  18                bne.s   loc_FFF71D96  ; XREF OUT: 0xFFF71D96:loc_FFF71D96
  FFF71D8F  C361              mov.b   r1, [r6]
loc_FFF71D91:
  ; XREF IN: 0xFFF71CF2(Code_Near_Jump)
  FFF71D91  6611              mov.l   #1, r1
  FFF71D93  3F6601            rtsd    #4, r6-r6
loc_FFF71D96:
  ; XREF IN: 0xFFF71D8E(Code_Near_Jump)
  FFF71D96  8069              mov.b   r1, 1[r6]
loc_FFF71D98:
  ; XREF IN: 0xFFF71D2D(Code_Near_Jump)
  FFF71D98  6621              mov.l   #2, r1
  FFF71D9A  3F6601            rtsd    #4, r6-r6
loc_FFF71D9D:
  ; XREF IN: 0xFFF71D3D(Code_Near_Jump), 0xFFF71D83(Code_Near_Jump)
  FFF71D9D  FB16FF            mov.l   #-1, r1
  FFF71DA0  3F6601            rtsd    #4, r6-r6
loc_FFF71DA3:
  ; XREF IN: 0xFFF71CED(Code_Near_Jump)
  FFF71DA3  6601              mov.l   #0, r1
  FFF71DA5  3F6601            rtsd    #4, r6-r6
