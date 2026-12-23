; ============================================================================
; Function: sub_FFF16962
; Address:  0xFFF16962 - 0xFFF16A45 (size=227 bytes, chunks=1)
; Callees (6):
;   -> 0xFFF1727B (sub_FFF1727B) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF16B6C (sub_FFF16B6C) [Code_Near_Call]
;   -> 0xFFF16A45 (sub_FFF16A45) [Code_Near_Call]
;   -> 0xFFF17212 (sub_FFF17212) [Code_Near_Call]
;   -> 0xFFF3C2D6 (sub_FFF3C2D6) [Code_Near_Call]
; ============================================================================

sub_FFF16962:
  ; XREF IN: 0xFFF23F63(Data_Offset)
  FFF16962  7EA6              push.l  r6
  FFF16964  6040              sub     #4, sp
  FFF16966  FB6250050000      mov.l   #byte_550, r6  ; XREF OUT: 0x00000550:byte_550
  FFF1696C  5964FE            movu.b  0FEh[r6], r4
  FFF1696F  6605              mov.l   #0, r5
  FFF16971  C305              mov.b   r5, 4+var_4[sp]
  FFF16973  6104              cmp     #0, r4
  FFF16975  210F              bne.b   loc_FFF16984  ; XREF OUT: 0xFFF16984:loc_FFF16984
  FFF16977  390409            bsr.w   sub_FFF1727B  ; XREF OUT: 0xFFF1727B:sub_FFF1727B
  FFF1697A  05F55502          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF1697E  F80404            mov.b   #4, 4+var_4[sp]
  FFF16981  38BF00            bra.w   loc_FFF16A40  ; XREF OUT: 0xFFF16A40:loc_FFF16A40
loc_FFF16984:
  ; XREF IN: 0xFFF16975(Code_Near_Jump)
  FFF16984  5A640101          movu.b  101h[r6], r4
  FFF16988  6114              cmp     #1, r4
  FFF1698A  1A                bne.s   loc_FFF16994  ; XREF OUT: 0xFFF16994:loc_FFF16994
  FFF1698B  EF02              mov.l   sp, r2
  FFF1698D  6611              mov.l   #1, r1
  FFF1698F  39DD01            bsr.w   sub_FFF16B6C  ; XREF OUT: 0xFFF16B6C:sub_FFF16B6C
  FFF16992  2E3D              bra.b   loc_FFF169CF  ; XREF OUT: 0xFFF169CF:loc_FFF169CF
loc_FFF16994:
  ; XREF IN: 0xFFF1698A(Code_Near_Jump)
  FFF16994  6154              cmp     #5, r4
  FFF16996  2407              bgtu.b  loc_FFF1699D  ; XREF OUT: 0xFFF1699D:loc_FFF1699D
  FFF16998  39AD00            bsr.w   sub_FFF16A45  ; XREF OUT: 0xFFF16A45:sub_FFF16A45
  FFF1699B  2E17              bra.b   loc_FFF169B2  ; XREF OUT: 0xFFF169B2:loc_FFF169B2
loc_FFF1699D:
  ; XREF IN: 0xFFF16996(Code_Near_Jump)
  FFF1699D  6164              cmp     #6, r4
  FFF1699F  2013              beq.b   loc_FFF169B2  ; XREF OUT: 0xFFF169B2:loc_FFF169B2
  FFF169A1  6174              cmp     #7, r4
  FFF169A3  200F              beq.b   loc_FFF169B2  ; XREF OUT: 0xFFF169B2:loc_FFF169B2
  FFF169A5  6184              cmp     #8, r4
  FFF169A7  212A              bne.b   loc_FFF169D1  ; XREF OUT: 0xFFF169D1:loc_FFF169D1
  FFF169A9  5965FF            movu.b  0FFh[r6], r5
  FFF169AC  6105              cmp     #0, r5
  FFF169AE  14                beq.s   loc_FFF169B2  ; XREF OUT: 0xFFF169B2:loc_FFF169B2
  FFF169AF  396308            bsr.w   sub_FFF17212  ; XREF OUT: 0xFFF17212:sub_FFF17212
loc_FFF169B2:
  ; XREF IN: 0xFFF1699B(Code_Near_Jump), 0xFFF1699F(Code_Near_Jump), 0xFFF169A3(Code_Near_Jump), 0xFFF169AE(Code_Near_Jump)
  FFF169B2  FBF240050000      mov.l   #byte_540, r15  ; XREF OUT: 0x00000540:byte_540
  FFF169B8  5A630201          movu.b  102h[r6], r3
  FFF169BC  EDF503            mov.l   0Ch[r15], r5
  FFF169BF  EF04              mov.l   sp, r4
  FFF169C1  FB222A060000      mov.l   #byte_62A, r2  ; XREF OUT: 0x0000062A:byte_62A
  FFF169C7  FB120C060000      mov.l   #byte_60C, r1  ; XREF OUT: 0x0000060C:byte_60C
  FFF169CD  7F15              jsr     r5
loc_FFF169CF:
  ; XREF IN: 0xFFF16992(Code_Near_Jump)
  FFF169CF  EF15              mov.l   r1, r5
loc_FFF169D1:
  ; XREF IN: 0xFFF169A7(Code_Near_Jump)
  FFF169D1  6105              cmp     #0, r5
  FFF169D3  2130              bne.b   loc_FFF16A03  ; XREF OUT: 0xFFF16A03:loc_FFF16A03
  FFF169D5  FBF240050000      mov.l   #byte_540, r15  ; XREF OUT: 0x00000540:byte_540
  FFF169DB  EDF502            mov.l   8[r15], r5
  FFF169DE  5A630201          movu.b  102h[r6], r3
  FFF169E2  FB222A060000      mov.l   #byte_62A, r2  ; XREF OUT: 0x0000062A:byte_62A
  FFF169E8  FB120C060000      mov.l   #byte_60C, r1  ; XREF OUT: 0x0000060C:byte_60C
  FFF169EE  7F15              jsr     r5
  FFF169F0  6111              cmp     #1, r1
  FFF169F2  1F                bne.s   loc_FFF169F9  ; XREF OUT: 0xFFF169F9:loc_FFF169F9
  FFF169F3  057C5502          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF169F7  2E49              bra.b   loc_FFF16A40  ; XREF OUT: 0xFFF16A40:loc_FFF16A40
loc_FFF169F9:
  ; XREF IN: 0xFFF169F2(Code_Near_Jump)
  FFF169F9  6121              cmp     #2, r1
  FFF169FB  2145              bne.b   loc_FFF16A40  ; XREF OUT: 0xFFF16A40:loc_FFF16A40
  FFF169FD  05D95802          bsr.a   sub_FFF3C2D6  ; XREF OUT: 0xFFF3C2D6:sub_FFF3C2D6
  FFF16A01  2E3F              bra.b   loc_FFF16A40  ; XREF OUT: 0xFFF16A40:loc_FFF16A40
loc_FFF16A03:
  ; XREF IN: 0xFFF169D3(Code_Near_Jump)
  FFF16A03  5A650101          movu.b  101h[r6], r5
  FFF16A07  6115              cmp     #1, r5
  FFF16A09  2037              beq.b   loc_FFF16A40  ; XREF OUT: 0xFFF16A40:loc_FFF16A40
  FFF16A0B  FB120C060000      mov.l   #byte_60C, r1  ; XREF OUT: 0x0000060C:byte_60C
  FFF16A11  FB2216060000      mov.l   #byte_616, r2  ; XREF OUT: 0x00000616:byte_616
  FFF16A17  66A3              mov.l   #0Ah, r3
  FFF16A19  7F8F              smovf
  FFF16A1B  6605              mov.l   #0, r5
  FFF16A1D  C765FD            mov.b   r5, 0FDh[r6]
  FFF16A20  C765FE            mov.b   r5, 0FEh[r6]
  FFF16A23  5A650101          movu.b  101h[r6], r5
  FFF16A27  6185              cmp     #8, r5
  FFF16A29  2111              bne.b   loc_FFF16A3A  ; XREF OUT: 0xFFF16A3A:loc_FFF16A3A
  FFF16A2B  FB120C060000      mov.l   #byte_60C, r1  ; XREF OUT: 0x0000060C:byte_60C
  FFF16A31  5815              movu.b  [r1], r5
  FFF16A33  75552D            cmp     #2Dh, r5 ; '-'
  FFF16A36  FCD161FF          scne.b  0FFh[r6]
loc_FFF16A3A:
  ; XREF IN: 0xFFF16A29(Code_Near_Jump)
  FFF16A3A  CA6603010201      mov.b   103h[r6], 102h[r6]
loc_FFF16A40:
  ; XREF IN: 0xFFF16981(Code_Near_Jump), 0xFFF169F7(Code_Near_Jump), 0xFFF169FB(Code_Near_Jump), 0xFFF16A01(Code_Near_Jump), 0xFFF16A09(Code_Near_Jump)
  FFF16A40  5801              movu.b  4+var_4[sp], r1
  FFF16A42  3F6602            rtsd    #8, r6-r6
